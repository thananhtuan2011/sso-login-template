const http = require("http");
const fs = require("fs");
const path = require("path");

const PORT = Number(process.env.PORT) || 3000;
const ROOT = __dirname;

const MIME_TYPES = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "application/javascript; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".gif": "image/gif",
  ".svg": "image/svg+xml",
  ".ico": "image/x-icon",
  ".webp": "image/webp",
  ".woff": "font/woff",
  ".woff2": "font/woff2",
  ".ttf": "font/ttf",
};

const sseClients = new Set();

function renderFtlPreview(searchParams) {
  const templatePath = path.join(ROOT, "template.ftl");
  const loginPath = path.join(ROOT, "login.ftl");

  let template = fs.readFileSync(templatePath, "utf8");
  const login = fs.readFileSync(loginPath, "utf8");

  // Extract <#if section=="form">...</#if> block from login.ftl
  const formMatch = login.match(
    /<#if\s+section\s*==\s*["']form["']\s*>([\s\S]*?)<\/#if>/i
  );
  let formHtml = formMatch ? formMatch[1] : login;

  // Extract optional <#if section=="info">...</#if> block from login.ftl
  const infoMatch = login.match(
    /<#if\s+section\s*==\s*["']info["']\s*>([\s\S]*?)<\/#if>/i
  );
  const infoHtml = infoMatch ? infoMatch[1] : "";

  // Strip macro wrapper from template.ftl
  template = template.replace(/<#macro\s+registrationLayout[\s\S]*?>/i, "");
  template = template.replace(/<\/#macro>/i, "");

  // Handle message block (previewable via ?error=1, ?warning=1, ?success=1, ?info=1, or ?message=...)
  let msgType = null;
  let msgSummary = searchParams.get("message");
  if (searchParams.has("error")) {
    msgType = "error";
    msgSummary = msgSummary || "Invalid username or password.";
  } else if (searchParams.has("warning")) {
    msgType = "warning";
    msgSummary = msgSummary || "Please verify your account details.";
  } else if (searchParams.has("success")) {
    msgType = "success";
    msgSummary = msgSummary || "Your password has been updated.";
  } else if (searchParams.has("info")) {
    msgType = "info";
    msgSummary = msgSummary || "Please sign in to continue.";
  }

  template = template.replace(
    /<#if\s+displayMessage\s*&&\s*message\?has_content\s*>([\s\S]*?)<\/#if>/i,
    (_, inner) => {
      if (!msgType) return "";
      return inner
        .replace(/\$\{message\.type\}/g, msgType)
        .replace(/\$\{kcSanitize\(message\.summary\)\?no_esc\}/g, msgSummary);
    }
  );

  // Handle displayInfo block
  const showInfo = searchParams.has("displayInfo") && infoHtml.trim().length > 0;
  template = template.replace(
    /<#if\s+displayInfo\s*>([\s\S]*?)<\/#if>/i,
    (_, inner) => (showInfo ? inner.replace(/<#nested\s+["']info["']\s*>/i, infoHtml) : "")
  );

  // Inject form section
  let html = template.replace(/<#nested\s+["']form["']\s*>/i, formHtml);

  // Replace common Keycloak FreeMarker variables
  const username = searchParams.get("username") || "";
  const replacements = [
    [/\$\{url\.resourcesPath\}/g, "/resources"],
    [/\$\{url\.loginAction\}/g, "/preview-submit"],
    [/\$\{url\.registrationUrl\}/g, "#register"],
    [/\$\{url\.loginResetCredentialsUrl\}/g, "#forgot-password"],
    [/\$\{msg\(\s*["']loginTitle["'][\s\S]*?\)\}/g, "Sign in to Bcons SSO"],
    [/\$\{msg\(\s*["']doLogIn["']\s*\)\}/g, "Sign In"],
    [/\$\{\(\s*login\.username!['"]{2}\s*\)\}/g, username],
    [/\$\{login\.username!['"]{2}\}/g, username],
  ];

  for (const [pattern, value] of replacements) {
    html = html.replace(pattern, value);
  }

  // Inject live-reload client script
  const liveReloadScript = `
<script>
(() => {
  const es = new EventSource("/__reload");
  es.onmessage = (e) => {
    if (e.data === "reload") window.location.reload();
  };
})();
</script>`;

  if (/<\/body>/i.test(html)) {
    html = html.replace(/<\/body>/i, `${liveReloadScript}\n</body>`);
  } else {
    html += liveReloadScript;
  }

  return html;
}

const server = http.createServer((req, res) => {
  const urlObj = new URL(req.url, `http://localhost:${PORT}`);
  const pathname = decodeURIComponent(urlObj.pathname);

  if (pathname === "/__reload") {
    res.writeHead(200, {
      "Content-Type": "text/event-stream",
      "Cache-Control": "no-cache",
      Connection: "keep-alive",
    });
    res.write("data: connected\n\n");
    sseClients.add(res);
    req.on("close", () => sseClients.delete(res));
    return;
  }

  if (pathname === "/preview-submit" && req.method === "POST") {
    res.writeHead(302, { Location: "/?error=1" });
    res.end();
    return;
  }

  if (pathname === "/" || pathname === "/index.html") {
    try {
      const html = renderFtlPreview(urlObj.searchParams);
      res.writeHead(200, {
        "Content-Type": "text/html; charset=utf-8",
        "Cache-Control": "no-store",
      });
      res.end(html);
    } catch (err) {
      res.writeHead(500, { "Content-Type": "text/plain; charset=utf-8" });
      res.end(`Preview render error:\n${err.stack || err.message}`);
    }
    return;
  }

  if (pathname.startsWith("/resources/")) {
    const safeRel = path.normalize(pathname).replace(/^(\.\.[/\\])+/, "");
    const filePath = path.join(ROOT, safeRel);
    if (!filePath.startsWith(path.join(ROOT, "resources"))) {
      res.writeHead(403);
      res.end("Forbidden");
      return;
    }

    fs.readFile(filePath, (err, data) => {
      if (err) {
        res.writeHead(404);
        res.end("Not Found");
        return;
      }
      const ext = path.extname(filePath).toLowerCase();
      res.writeHead(200, {
        "Content-Type": MIME_TYPES[ext] || "application/octet-stream",
        "Cache-Control": "no-store",
      });
      res.end(data);
    });
    return;
  }

  res.writeHead(404);
  res.end("Not Found");
});

// Watch files for live reload
let reloadTimer = null;
fs.watch(ROOT, { recursive: true }, (eventType, filename) => {
  if (!filename || filename.endsWith("preview-server.js")) return;
  clearTimeout(reloadTimer);
  reloadTimer = setTimeout(() => {
    for (const client of sseClients) {
      client.write("data: reload\n\n");
    }
  }, 100);
});

server.listen(PORT, "127.0.0.1", () => {
  console.log(`Keycloak Theme UI Preview running at http://localhost:${PORT}`);
  console.log(`Preview error alert state: http://localhost:${PORT}/?error=1`);
});
