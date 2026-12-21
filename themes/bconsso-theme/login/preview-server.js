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

function renderFtlPreview(searchParams, page = "login") {
  const isUpdatePassword = page === "update-password";
  const templatePath = path.join(ROOT, "template.ftl");
  const pagePath = path.join(
    ROOT,
    isUpdatePassword ? "login-update-password.ftl" : "login.ftl"
  );

  let template = fs.readFileSync(templatePath, "utf8");
  const pageSource = fs.readFileSync(pagePath, "utf8");

  // Extract <#if section=="form">...</#if> (or up to <#elseif section == "socialProviders">)
  const formMatch =
    pageSource.match(
      /<#if\s+section\s*==\s*["']form["']\s*>([\s\S]*?)<#elseif\s+section\s*==\s*["']socialProviders["']\s*>/i
    ) ||
    pageSource.match(
      /<#if\s+section\s*==\s*["']form["']\s*>([\s\S]*?)<\/#if>\s*<\/@layout\.registrationLayout>/i
    ) ||
    pageSource.match(
      /<#if\s+section\s*==\s*["']form["']\s*>([\s\S]*?)<\/#if>/i
    );
  let formHtml = formMatch ? formMatch[1] : pageSource;

  // Extract optional <#if section=="info">...</#if> block
  const infoMatch = pageSource.match(
    /<#if\s+section\s*==\s*["']info["']\s*>([\s\S]*?)<\/#if>/i
  );
  const infoHtml = infoMatch ? infoMatch[1] : "";

  // Strip macro wrapper from template.ftl
  template = template.replace(/<#macro\s+registrationLayout[\s\S]*?>/i, "");
  template = template.replace(/<\/#macro>/i, "");

  // Handle <#if showSocial>...</#if>
  template = template.replace(
    /<#if\s+showSocial\s*>([\s\S]*?)<\/#if>/i,
    (_, inner) => (isUpdatePassword ? "" : inner)
  );

  // Handle message block (previewable via ?error=1, ?warning=1, ?success=1, ?info=1, or ?message=...)
  let msgType = null;
  let msgSummary = searchParams.get("message");
  if (searchParams.has("error")) {
    msgType = "error";
    msgSummary =
      msgSummary ||
      (isUpdatePassword
        ? "Password confirmation doesn't match."
        : "Invalid username or password.");
  } else if (searchParams.has("warning")) {
    msgType = "warning";
    msgSummary =
      msgSummary ||
      (isUpdatePassword
        ? "You need to change your password to activate your account."
        : "Please verify your account details.");
  } else if (searchParams.has("success")) {
    msgType = "success";
    msgSummary = msgSummary || "Your password has been updated.";
  } else if (searchParams.has("info")) {
    msgType = "info";
    msgSummary = msgSummary || "Please sign in to continue.";
  } else if (isUpdatePassword) {
    msgType = "warning";
    msgSummary =
      msgSummary ||
      "You need to change your password to activate your account.";
  }

  // Handle update-password FreeMarker conditionals in formHtml
  if (isUpdatePassword) {
    const hasFieldError = searchParams.has("error");
    formHtml = formHtml
      .replace(
        /<#if\s+messagesPerField\.existsError\([^)]*\)\s*>true<\/#if>/g,
        hasFieldError ? "true" : ""
      )
      .replace(
        /<#if\s+messagesPerField\.existsError\([^)]*\)\s*>([^<]*)<#else>([^<]*)<\/#if>/g,
        (_, errBranch, okBranch) => (hasFieldError ? errBranch : okBranch)
      )
      .replace(
        /<#if\s+messagesPerField\.existsError\('password'\)\s*>([\s\S]*?)<\/#if>/g,
        (_, inner) =>
          hasFieldError
            ? inner.replace(
                /\$\{kcSanitize\(messagesPerField\.get\('password'\)\)\?no_esc\}/g,
                "Password must be at least 8 characters."
              )
            : ""
      )
      .replace(
        /<#if\s+messagesPerField\.existsError\('password-confirm'\)\s*>([\s\S]*?)<\/#if>/g,
        (_, inner) =>
          hasFieldError
            ? inner.replace(
                /\$\{kcSanitize\(messagesPerField\.get\('password-confirm'\)\)\?no_esc\}/g,
                "Password confirmation doesn't match."
              )
            : ""
      )
      .replace(
        /<#if\s+isAppInitiatedAction\?\?\s*>([\s\S]*?)<\/#if>/g,
        (_, inner) => (searchParams.has("aia") ? inner : "")
      );
  }

  template = template.replace(
    /<#if\s+displayMessage\s*&&\s*message\?has_content\s*>([\s\S]*?)<\/#if>\s*(?=<#nested\s+["']form["']\s*>)/i,
    (_, inner) => {
      if (!msgType) return "";
      const showRestart = msgType === "error" || msgType === "warning";
      return inner
        .replace(
          /<#if\s+\(message\.type\s*==\s*'error'\s*\|\|\s*message\.type\s*==\s*'warning'\)\s*&&\s*url\?\?\s*&&\s*url\.loginRestartFlowUrl\?has_content\s*>([\s\S]*?)<\/#if>/i,
          (__, restartInner) => (showRestart ? restartInner : "")
        )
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

  // Inject form section & mock Google + Microsoft social providers for login preview
  const previewSocialProviders = isUpdatePassword
    ? ""
    : `
      <div class="flex items-center gap-4 my-6 animate-fade-in delay-600">
          <div class="flex-1 h-px bg-gradient-to-r from-transparent via-orange-200 to-transparent"></div>
          <span class="text-[11px] text-amber-400 font-semibold tracking-widest uppercase">or</span>
          <div class="flex-1 h-px bg-gradient-to-r from-transparent via-orange-200 to-transparent"></div>
      </div>
      <div id="kc-social-providers" class="grid grid-cols-2 gap-3 animate-slide-up delay-600">
          <a id="social-google" href="#google-login" class="flex items-center justify-center gap-2.5 py-3 px-4 rounded-xl bg-white/70 border border-orange-100 hover:border-orange-300 hover:bg-orange-50/80 hover:-translate-y-0.5 transition-all duration-300 group">
              <svg class="w-5 h-5 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                  <path fill="#EA4335" d="M5.266 9.765C6.199 6.939 8.854 4.909 12 4.909c1.691 0 3.218.6 4.418 1.582L19.91 3C17.782 1.145 15.055 0 12 0 7.27 0 3.198 2.698 1.24 6.65l4.026 3.115z" />
                  <path fill="#34A853" d="M16.041 18.013A7.461 7.461 0 0112 19.091c-3.134 0-5.781-2.014-6.723-4.823l-4.04 3.067C3.193 21.294 7.265 24 12 24c2.933 0 5.735-1.043 7.834-3l-3.793-2.987z" />
                  <path fill="#4A90D9" d="M19.834 21c2.195-2.048 3.62-5.097 3.62-9 0-.71-.109-1.473-.273-2.182H12v4.637h6.436c-.317 1.559-1.17 2.766-2.395 3.558L19.834 21z" />
                  <path fill="#FBBC05" d="M5.277 14.268A7.12 7.12 0 014.909 12c0-.782.125-1.533.357-2.235L1.24 6.65A11.934 11.934 0 000 12c0 1.92.445 3.73 1.237 5.335l4.04-3.067z" />
              </svg>
              <span class="text-sm font-semibold text-amber-800">Google</span>
          </a>
          <a id="social-microsoft" href="#microsoft-login" class="flex items-center justify-center gap-2.5 py-3 px-4 rounded-xl bg-white/70 border border-orange-100 hover:border-orange-300 hover:bg-orange-50/80 hover:-translate-y-0.5 transition-all duration-300 group">
              <svg class="w-5 h-5 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                  <path fill="#F25022" d="M1 1h10.5v10.5H1z" />
                  <path fill="#7FBA00" d="M12.5 1H23v10.5H12.5z" />
                  <path fill="#00A4EF" d="M1 12.5h10.5V23H1z" />
                  <path fill="#FFB900" d="M12.5 12.5H23V23H12.5z" />
              </svg>
              <span class="text-sm font-semibold text-amber-800">Microsoft</span>
          </a>
      </div>`;

  let html = template
    .replace(/<#nested\s+["']form["']\s*>/i, formHtml)
    .replace(/<#nested\s+["']socialProviders["']\s*>/i, previewSocialProviders);

  // Replace common Keycloak FreeMarker variables
  const username = searchParams.get("username") || "";
  const replacements = [
    [/\$\{url\.resourcesPath\}/g, "/resources"],
    [/\$\{url\.loginAction\}/g, "/preview-submit"],
    [/\$\{url\.registrationUrl\}/g, "#register"],
    [/\$\{url\.loginResetCredentialsUrl\}/g, "#forgot-password"],
    [/\$\{url\.loginRestartFlowUrl\}/g, "/"],
    [/\$\{msg\(\s*["']restartLoginTooltip["']\s*\)\}/g, "Restart login"],
    [/\$\{pageTitle\}/g, isUpdatePassword ? "Update password" : "Sign in to your account"],
    [/\$\{pageSubtitle\}/g, isUpdatePassword ? "Create a strong new password to protect your account" : "Enter your credentials to access your dashboard"],
    [/\$\{msg\(\s*["']loginTitle["'][\s\S]*?\)\}/g, "Sign in to Bcons SSO"],
    [/\$\{msg\(\s*["']doLogIn["']\s*\)\}/g, "Sign In"],
    [/\$\{msg\(\s*["']updatePasswordTitle["']\s*\)\}/g, "Update password"],
    [/\$\{msg\(\s*["']passwordNew["']\s*\)\}/g, "New Password"],
    [/\$\{msg\(\s*["']passwordConfirm["']\s*\)\}/g, "Confirm password"],
    [/\$\{msg\(\s*["']logoutOtherSessions["']\s*\)\}/g, "Sign out from other devices"],
    [/\$\{msg\(\s*["']doSubmit["']\s*\)\}/g, "Submit"],
    [/\$\{msg\(\s*["']doCancel["']\s*\)\}/g, "Cancel"],
    [/\$\{username!['"]{2}\}/g, username],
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

  if (pathname === "/" || pathname === "/index.html" || pathname === "/update-password") {
    try {
      const page = pathname === "/update-password" ? "update-password" : "login";
      const html = renderFtlPreview(urlObj.searchParams, page);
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
