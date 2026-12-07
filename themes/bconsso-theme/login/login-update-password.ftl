<#import "template.ftl" as layout>
<@layout.registrationLayout
    displayMessage=!messagesPerField.existsError('password','password-confirm')
    displayInfo=false
    pageTitle=msg("updatePasswordTitle")
    pageSubtitle="Create a strong new password to protect your account"
    showSocial=false;
    section>
    <#if section == "form">
        <form id="kc-passwd-update-form"
              class="space-y-5"
              action="${url.loginAction}"
              method="post">
            <!-- Hidden fields for browser password managers -->
            <input type="text"
                   id="username"
                   name="username"
                   value="${username!''}"
                   autocomplete="username"
                   readonly="readonly"
                   class="hidden"
                   aria-hidden="true" />
            <input type="password"
                   id="password"
                   name="password"
                   autocomplete="current-password"
                   class="hidden"
                   aria-hidden="true" />

            <!-- New Password -->
            <div class="animate-slide-up delay-200">
                <label for="password-new"
                       class="text-xs font-semibold text-amber-700 uppercase tracking-wider mb-1.5 block">
                    ${msg("passwordNew")}
                </label>
                <div class="relative focus-ring rounded-xl transition-shadow duration-300">
                    <span class="absolute left-4 top-1/2 -translate-y-1/2 text-amber-400">
                        <svg class="w-[18px] h-[18px]"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                        </svg>
                    </span>
                    <input type="password"
                           id="password-new"
                           name="password-new"
                           autofocus
                           autocomplete="new-password"
                           placeholder="••••••••"
                           aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"
                           class="w-full pl-11 pr-11 py-3.5 rounded-xl bg-white/70 border-2 <#if messagesPerField.existsError('password','password-confirm')>border-rose-300 focus:border-rose-400<#else>border-orange-100 focus:border-orange-400</#if> focus:bg-white outline-none text-amber-900 placeholder-amber-300 text-sm font-medium transition-all duration-300" />
                    <button type="button"
                            data-toggle-password="password-new"
                            aria-label="Toggle new password visibility"
                            class="absolute right-3.5 top-1/2 -translate-y-1/2 text-amber-400 hover:text-orange-500 transition-colors p-1">
                        <svg data-eye-open
                             class="w-[18px] h-[18px]"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                        </svg>
                        <svg data-eye-closed
                             class="w-[18px] h-[18px] hidden"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                        </svg>
                    </button>
                </div>

                <!-- Password Strength Meter -->
                <div class="mt-2.5 flex gap-1.5">
                    <div class="flex-1 h-1 rounded-full bg-orange-100 overflow-hidden">
                        <div id="updStr1" class="h-full strength-bar rounded-full w-0"></div>
                    </div>
                    <div class="flex-1 h-1 rounded-full bg-orange-100 overflow-hidden">
                        <div id="updStr2" class="h-full strength-bar rounded-full w-0"></div>
                    </div>
                    <div class="flex-1 h-1 rounded-full bg-orange-100 overflow-hidden">
                        <div id="updStr3" class="h-full strength-bar rounded-full w-0"></div>
                    </div>
                    <div class="flex-1 h-1 rounded-full bg-orange-100 overflow-hidden">
                        <div id="updStr4" class="h-full strength-bar rounded-full w-0"></div>
                    </div>
                </div>
                <p id="updStrLabel" class="text-xs text-amber-400 mt-1 ml-0.5">&nbsp;</p>

                <#if messagesPerField.existsError('password')>
                    <p id="input-error-password"
                       class="text-xs text-rose-500 font-medium mt-1 ml-1"
                       aria-live="polite">
                        ${kcSanitize(messagesPerField.get('password'))?no_esc}
                    </p>
                </#if>
            </div>

            <!-- Confirm Password -->
            <div class="animate-slide-up delay-300">
                <label for="password-confirm"
                       class="text-xs font-semibold text-amber-700 uppercase tracking-wider mb-1.5 block">
                    ${msg("passwordConfirm")}
                </label>
                <div class="relative focus-ring rounded-xl transition-shadow duration-300">
                    <span class="absolute left-4 top-1/2 -translate-y-1/2 text-amber-400">
                        <svg class="w-[18px] h-[18px]"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                        </svg>
                    </span>
                    <input type="password"
                           id="password-confirm"
                           name="password-confirm"
                           autocomplete="new-password"
                           placeholder="••••••••"
                           aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"
                           class="w-full pl-11 pr-11 py-3.5 rounded-xl bg-white/70 border-2 <#if messagesPerField.existsError('password-confirm')>border-rose-300 focus:border-rose-400<#else>border-orange-100 focus:border-orange-400</#if> focus:bg-white outline-none text-amber-900 placeholder-amber-300 text-sm font-medium transition-all duration-300" />
                    <button type="button"
                            data-toggle-password="password-confirm"
                            aria-label="Toggle confirm password visibility"
                            class="absolute right-3.5 top-1/2 -translate-y-1/2 text-amber-400 hover:text-orange-500 transition-colors p-1">
                        <svg data-eye-open
                             class="w-[18px] h-[18px]"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                        </svg>
                        <svg data-eye-closed
                             class="w-[18px] h-[18px] hidden"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                        </svg>
                    </button>
                </div>

                <p id="confirmMatchHint" class="text-xs mt-1.5 ml-1 hidden"></p>

                <#if messagesPerField.existsError('password-confirm')>
                    <p id="input-error-password-confirm"
                       class="text-xs text-rose-500 font-medium mt-1 ml-1"
                       aria-live="polite">
                        ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                    </p>
                </#if>
            </div>

            <!-- Logout other sessions -->
            <div class="flex items-center justify-between animate-slide-up delay-400">
                <label for="logout-sessions" class="flex items-center gap-2.5 cursor-pointer select-none">
                    <div class="relative">
                        <input type="checkbox"
                               id="logout-sessions"
                               name="logout-sessions"
                               value="on"
                               checked
                               class="sr-only peer" />
                        <div class="w-9 h-5 rounded-full bg-orange-200 peer-checked:bg-gradient-to-r peer-checked:from-orange-400 peer-checked:to-amber-400 transition-all duration-300"></div>
                        <div class="absolute top-0.5 left-0.5 w-4 h-4 rounded-full bg-white shadow-sm peer-checked:translate-x-4 transition-transform duration-300"></div>
                    </div>
                    <span class="text-sm text-amber-700 font-medium">${msg("logoutOtherSessions")}</span>
                </label>
            </div>

            <!-- Submit & Optional Cancel -->
            <div class="animate-slide-up delay-500 pt-1 space-y-3">
                <button type="submit"
                        id="updSubmitBtn"
                        class="relative w-full py-4 rounded-xl bg-gradient-to-r from-orange-500 via-amber-500 to-yellow-500 animate-gradient-x text-white font-bold text-sm tracking-wide shadow-lg shadow-orange-200/60 hover:shadow-xl hover:shadow-orange-300/60 hover:-translate-y-0.5 active:translate-y-0 transition-all duration-300 overflow-hidden group disabled:opacity-60 disabled:cursor-not-allowed">
                    <span id="updBtnText" class="flex items-center justify-center gap-2">
                        ${msg("doSubmit")}
                        <svg class="w-4 h-4 group-hover:translate-x-1 transition-transform"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24"
                             aria-hidden="true">
                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2.5"
                                  d="M13 7l5 5m0 0l-5 5m5-5H6" />
                        </svg>
                    </span>
                    <span id="updBtnLoading" class="hidden absolute inset-0 items-center justify-center">
                        <svg class="w-5 h-5 animate-spin" fill="none" viewBox="0 0 24 24" aria-hidden="true">
                            <circle cx="12" cy="12" r="10" stroke="white" stroke-width="3" opacity=".3" />
                            <path d="M4 12a8 8 0 018-8" stroke="white" stroke-width="3" stroke-linecap="round" />
                        </svg>
                    </span>
                </button>

                <#if isAppInitiatedAction??>
                    <button type="submit"
                            name="cancel-aia"
                            value="true"
                            class="w-full py-3 rounded-xl bg-white/70 border-2 border-orange-100 hover:border-orange-300 hover:bg-orange-50/80 text-amber-800 font-semibold text-sm transition-all duration-300">
                        ${msg("doCancel")}
                    </button>
                </#if>
            </div>
        </form>

        <script>
            (function () {
                const form = document.getElementById("kc-passwd-update-form");
                const newPass = document.getElementById("password-new");
                const confirmPass = document.getElementById("password-confirm");
                const matchHint = document.getElementById("confirmMatchHint");
                const submitBtn = document.getElementById("updSubmitBtn");
                const btnText = document.getElementById("updBtnText");
                const btnLoading = document.getElementById("updBtnLoading");

                // Toggle visibility for both password inputs
                document.querySelectorAll("[data-toggle-password]").forEach(function (btn) {
                    btn.addEventListener("click", function () {
                        const targetId = btn.getAttribute("data-toggle-password");
                        const input = document.getElementById(targetId);
                        if (!input) return;
                        const isPassword = input.type === "password";
                        input.type = isPassword ? "text" : "password";
                        const eyeOpen = btn.querySelector("[data-eye-open]");
                        const eyeClosed = btn.querySelector("[data-eye-closed]");
                        if (eyeOpen) eyeOpen.classList.toggle("hidden", isPassword);
                        if (eyeClosed) eyeClosed.classList.toggle("hidden", !isPassword);
                    });
                });

                // Password strength meter
                const bars = [
                    document.getElementById("updStr1"),
                    document.getElementById("updStr2"),
                    document.getElementById("updStr3"),
                    document.getElementById("updStr4"),
                ];
                const strLabel = document.getElementById("updStrLabel");
                const colors = ["bg-rose-400", "bg-orange-400", "bg-amber-400", "bg-emerald-400"];
                const labels = ["", "Weak", "Fair", "Good", "Strong"];
                const labelColors = ["", "text-rose-400", "text-orange-400", "text-amber-500", "text-emerald-500"];

                function updateStrength() {
                    if (!newPass || !strLabel) return;
                    const v = newPass.value;
                    let score = 0;
                    if (v.length >= 6) score++;
                    if (v.length >= 10) score++;
                    if (/[A-Z]/.test(v) && /[a-z]/.test(v)) score++;
                    if (/[^A-Za-z0-9]/.test(v)) score++;

                    bars.forEach(function (b, i) {
                        if (!b) return;
                        b.className = "h-full strength-bar rounded-full transition-all duration-400";
                        if (i < score) {
                            b.style.width = "100%";
                            b.classList.add(colors[score - 1]);
                        } else {
                            b.style.width = "0";
                        }
                    });

                    strLabel.textContent = v ? (labels[score] || "") : "\u00A0";
                    strLabel.className = "text-xs mt-1 ml-0.5 transition-colors duration-300 " + (labelColors[score] || "text-amber-400");
                }

                function updateMatchHint() {
                    if (!newPass || !confirmPass || !matchHint) return;
                    if (!confirmPass.value) {
                        matchHint.classList.add("hidden");
                        return;
                    }
                    matchHint.classList.remove("hidden");
                    if (newPass.value === confirmPass.value) {
                        matchHint.textContent = "Passwords match";
                        matchHint.className = "text-xs mt-1.5 ml-1 font-medium text-emerald-600";
                    } else {
                        matchHint.textContent = "Passwords do not match";
                        matchHint.className = "text-xs mt-1.5 ml-1 font-medium text-rose-500";
                    }
                }

                if (newPass) {
                    newPass.addEventListener("input", function () {
                        updateStrength();
                        updateMatchHint();
                    });
                }
                if (confirmPass) {
                    confirmPass.addEventListener("input", updateMatchHint);
                }

                if (form && submitBtn) {
                    form.addEventListener("submit", function (e) {
                        const submitter = e.submitter;
                        if (submitter && submitter.name === "cancel-aia") return;
                        submitBtn.disabled = true;
                        if (btnText) btnText.classList.add("opacity-0");
                        if (btnLoading) {
                            btnLoading.classList.remove("hidden");
                            btnLoading.classList.add("flex");
                        }
                    });
                }
            })();
        </script>
    </#if>
</@layout.registrationLayout>
