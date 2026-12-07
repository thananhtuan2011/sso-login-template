      // -- Toggle password visibility --
      const passInput = document.getElementById("passInput");
      const togglePass = document.getElementById("togglePass");
      const eyeOpen = document.getElementById("eyeOpen");
      const eyeClosed = document.getElementById("eyeClosed");

      if (togglePass && passInput) {
          togglePass.addEventListener("click", () => {
              const isPassword = passInput.type === "password";
              passInput.type = isPassword ? "text" : "password";
              eyeOpen?.classList.toggle("hidden", isPassword);
              eyeClosed?.classList.toggle("hidden", !isPassword);
          });
      }

  

      // -- Password strength meter --
      const str1 = document.getElementById("str1");
      const str2 = document.getElementById("str2");
      const str3 = document.getElementById("str3");
      const str4 = document.getElementById("str4");
      const strLabel = document.getElementById("strLabel");
      const bars = [str1, str2, str3, str4];
      const colors = [
          "bg-rose-400",
          "bg-orange-400",
          "bg-amber-400",
          "bg-emerald-400",
      ];
      const labels = ["", "Weak", "Fair", "Good", "Strong ??"];
      const labelColors = [
          "",
          "text-rose-400",
          "text-orange-400",
          "text-amber-500",
          "text-emerald-500",
      ];

      if (passInput && strLabel) {
          passInput.addEventListener("input", () => {
              const v = passInput.value;
              let score = 0;
              if (v.length >= 6) score++;
              if (v.length >= 10) score++;
              if (/[A-Z]/.test(v) && /[a-z]/.test(v)) score++;
              if (/[^A-Za-z0-9]/.test(v)) score++;

              bars.forEach((b, i) => {
                  if (!b) return;
                  b.className =
                      "h-full strength-bar rounded-full transition-all duration-400";
                  if (i < score) {
                      b.style.width = "100%";
                      b.classList.add(colors[score - 1]);
                  } else {
                      b.style.width = "0";
                  }
              });

              strLabel.textContent = v ? labels[score] || "" : "\u00A0";
              strLabel.className =
                  "text-xs mt-1 ml-0.5 transition-colors duration-300 " +
                  (labelColors[score] || "text-amber-400");
          });
      }

      // -- Form submission with animation --
      const loginForm = document.getElementById("loginForm");
      const submitBtn = document.getElementById("submitBtn");
      const btnText = document.getElementById("btnText");
      const btnLoading = document.getElementById("btnLoading");
      const btnSuccess = document.getElementById("btnSuccess");

      if (loginForm && submitBtn) {
          loginForm.addEventListener("submit", () => {
              submitBtn.disabled = true;
              btnText?.classList.add("hidden");
              btnLoading?.classList.remove("hidden");
          });
      }

      // -- Confetti --
      function createConfetti() {
          const container = document.getElementById("confettiContainer");
          const emojis = ["??", "?", "??", "??", "?", "??", "??"];
          const confettiColors = [
              "#fb923c",
              "#fbbf24",
              "#f472b6",
              "#a78bfa",
              "#34d399",
              "#38bdf8",
          ];

          for (let i = 0; i < 50; i++) {
              const el = document.createElement("div");
              const isEmoji = Math.random() > 0.6;

              if (isEmoji) {
                  el.textContent = emojis[Math.floor(Math.random() * emojis.length)];
                  el.style.fontSize = Math.random() * 14 + 10 + "px";
              } else {
                  el.style.width = Math.random() * 8 + 4 + "px";
                  el.style.height = el.style.width;
                  el.style.borderRadius = Math.random() > 0.5 ? "50%" : "2px";
                  el.style.background =
                      confettiColors[Math.floor(Math.random() * confettiColors.length)];
              }

              el.style.position = "absolute";
              el.style.left = Math.random() * 100 + "%";
              el.style.top = Math.random() * 40 + 30 + "%";
              el.style.animation = `confetti-fall ${Math.random() * 1.5 + 1}s ease-out ${Math.random() * 0.5}s forwards`;
              el.style.pointerEvents = "none";

              container.appendChild(el);
          }

          setTimeout(() => {
              container.innerHTML = "";
          }, 3000);
      }

      // -- Focus animation for inputs --
      document
          .querySelectorAll(
              'input[type="email"], input[type="password"], input[type="text"]',
          )
          .forEach((input) => {
              input.addEventListener("focus", () => {
                  input
                      .closest(".focus-ring")
                      ?.classList.add("ring-3", "ring-orange-200/50");
              });
              input.addEventListener("blur", () => {
                  input
                      .closest(".focus-ring")
                      ?.classList.remove("ring-3", "ring-orange-200/50");
              });
          });
const url = new URL(window.location.href);
const isStuck = url.pathname.includes('/login-actions/authenticate');
const hasSessionCode = url.searchParams.has('session_code');

if (isStuck && !hasSessionCode) {
    // Logout SSO tru?c d? clear session cu
    const baseUrl = 'http://ssodev.bcons-innovation.com.vn/realms/bcons-wfl';
    const loginUrl = baseUrl + '/protocol/openid-connect/auth'
        + '?client_id=bcons-portal'
        + '&response_type=code'
        + '&redirect_uri=http://bdstest.bcons-innovation.com.vn'
        + '&prompt=login';

    window.location.href = baseUrl 
        + '/protocol/openid-connect/logout'
        + '?post_logout_redirect_uri=' + encodeURIComponent(loginUrl)
        + '&client_id=bcons-portal';
}