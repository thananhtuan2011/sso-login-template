    <#import "template.ftl" as layout>
        <@layout.registrationLayout displayInfo=false; section>
            <#if section=="form">
                <!-- Form -->
                <form id="kc-form-login" class="space-y-5" action="${url.loginAction}" novalidate method="post">
                    <!-- Username -->
                    <div class="animate-slide-up delay-200">
                        <label for="username" class="text-xs font-semibold text-amber-700 uppercase tracking-wider mb-1.5 block">User</label>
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
                                          d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                                </svg>
                            </span>
                            <input id="username"
                                   type="text"
                                   name="username"
                                   value="${(login.username!'')}"
                                   placeholder="Enter your username"
                                   autofocus
                                   class="w-full pl-11 pr-11 py-3.5 rounded-xl bg-white/70 border-2 border-orange-100 focus:border-orange-400 focus:bg-white outline-none text-amber-900 placeholder-amber-300 text-sm font-medium transition-all duration-300"
                                   autocomplete="username" />
                        </div>
                        <p id="usernameError" class="text-xs text-rose-400 mt-1 ml-1 hidden">
                            Please enter your username
                        </p>
                    </div>

                    <!-- Password -->
                    <div class="animate-slide-up delay-300">
                        <div class="flex justify-between items-center mb-1.5">
                            <label class="text-xs font-semibold text-amber-700 uppercase tracking-wider">Password</label>
                            <a href="#"
                               class="text-xs font-semibold text-orange-500 hover:text-orange-600 transition-colors relative group">
                                Forgot?
                                <span class="absolute -bottom-0.5 left-0 w-0 h-px bg-orange-400 group-hover:w-full transition-all duration-300"></span>
                            </a>
                        </div>
                        <div class="relative focus-ring rounded-xl transition-shadow duration-300">
                            <span class="absolute left-4 top-1/2 -translate-y-1/2 text-amber-400">
                                <svg class="w-[18px] h-[18px]"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2"
                                          d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                                </svg>
                            </span>
                            <input id="passInput"
                                   type="password"
                                   name="password" 
                                   placeholder="••••••••"
                                   class="w-full pl-11 pr-11 py-3.5 rounded-xl bg-white/70 border-2 border-orange-100 focus:border-orange-400 focus:bg-white outline-none text-amber-900 placeholder-amber-300 text-sm font-medium transition-all duration-300"
                                   autocomplete="current-password" />
                            <button type="button"
                                    id="togglePass"
                                    class="absolute right-3.5 top-1/2 -translate-y-1/2 text-amber-400 hover:text-orange-500 transition-colors">
                                <svg id="eyeOpen"
                                     class="w-5 h-5"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2"
                                          d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2"
                                          d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                                </svg>
                                <svg id="eyeClosed"
                                     class="w-5 h-5 hidden"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2"
                                          d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                                </svg>
                            </button>
                        </div>
                        <!-- Password strength meter -->
                        <div class="flex gap-1.5 mt-2.5">
                            <div class="h-1 rounded-full flex-1 bg-orange-100 overflow-hidden">
                                <div id="str1"
                                     class="h-full strength-bar rounded-full w-0"></div>
                            </div>
                            <div class="h-1 rounded-full flex-1 bg-orange-100 overflow-hidden">
                                <div id="str2"
                                     class="h-full strength-bar rounded-full w-0"></div>
                            </div>
                            <div class="h-1 rounded-full flex-1 bg-orange-100 overflow-hidden">
                                <div id="str3"
                                     class="h-full strength-bar rounded-full w-0"></div>
                            </div>
                            <div class="h-1 rounded-full flex-1 bg-orange-100 overflow-hidden">
                                <div id="str4"
                                     class="h-full strength-bar rounded-full w-0"></div>
                            </div>
                        </div>
                        <p id="strLabel"
                           class="text-xs mt-1 ml-0.5 text-amber-400 transition-colors duration-300">
                            &nbsp;
                        </p>
                    </div>

                    <!-- Remember + 2FA toggle -->
                    <div class="flex items-center justify-between animate-fade-in delay-400">
                        <label class="flex items-center gap-2.5 cursor-pointer group">
                            <div class="relative">
                                <input type="checkbox" class="sr-only peer" checked />
                                <div class="w-9 h-5 rounded-full bg-orange-200 peer-checked:bg-gradient-to-r peer-checked:from-orange-400 peer-checked:to-amber-400 transition-all duration-300"></div>
                                <div class="absolute top-0.5 left-0.5 w-4 h-4 rounded-full bg-white shadow-sm peer-checked:translate-x-4 transition-transform duration-300"></div>
                            </div>
                            <span class="text-sm text-amber-700 font-medium">Remember me</span>
                        </label>
                    </div>
                    <!-- Submit -->
                    <div class="animate-slide-up delay-500 pt-1">
                        <button type="submit"
                                id="submitBtn"
                                value="${msg('doLogIn')}"
                                class="relative w-full py-4 rounded-xl bg-gradient-to-r from-orange-500 via-amber-500 to-yellow-500 animate-gradient-x text-white font-bold text-sm tracking-wide shadow-lg shadow-orange-200/60 hover:shadow-xl hover:shadow-orange-300/60 hover:-translate-y-0.5 active:translate-y-0 transition-all duration-300 overflow-hidden group disabled:opacity-60 disabled:cursor-not-allowed">
                            <!-- default state -->
                            <span id="btnText"
                                  class="flex items-center justify-center gap-2">
                                Sign In
                                <svg class="w-4 h-4 group-hover:translate-x-1 transition-transform"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2.5"
                                          d="M13 7l5 5m0 0l-5 5m5-5H6" />
                                </svg>
                            </span>
                            <!-- loading state -->
                            <span id="btnLoading"
                                  class="hidden absolute inset-0 items-center justify-center">
                                <svg class="w-5 h-5 animate-spin"
                                     fill="none"
                                     viewBox="0 0 24 24">
                                    <circle cx="12"
                                            cy="12"
                                            r="10"
                                            stroke="white"
                                            stroke-width="3"
                                            opacity=".3" />
                                    <path d="M4 12a8 8 0 018-8"
                                          stroke="white"
                                          stroke-width="3"
                                          stroke-linecap="round" />
                                </svg>
                            </span>
                            <!-- success state -->
                            <span id="btnSuccess"
                                  class="hidden absolute inset-0 items-center justify-center">
                                <svg class="w-6 h-6 text-white"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24"
                                     stroke-width="3">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          d="M5 13l4 4L19 7"
                                          style=" stroke-dasharray: 30;
                                                  stroke-dashoffset: 30;
                                                  animation: check-draw 0.5s ease 0.2s forwards;" />
                                </svg>
                            </span>
                            <!-- ripple -->
                            <div id="btnRipple"
                                 class="absolute w-6 h-6 rounded-full bg-white/40 hidden"
                                 style="animation: ripple 0.6s ease-out"></div>
                        </button>
                    </div>
                </form>
            <#elseif section == "socialProviders">
                <#if social?? && social.providers?has_content>
                    <#if realm.password>
                        <!-- Divider -->
                        <div class="flex items-center gap-4 my-6 animate-fade-in delay-600">
                            <div class="flex-1 h-px bg-gradient-to-r from-transparent via-orange-200 to-transparent"></div>
                            <span class="text-[11px] text-amber-400 font-semibold tracking-widest uppercase">or</span>
                            <div class="flex-1 h-px bg-gradient-to-r from-transparent via-orange-200 to-transparent"></div>
                        </div>
                    </#if>

                    <!-- Social Login Providers -->
                    <#assign providerCount = social.providers?size>
                    <div id="kc-social-providers"
                         class="grid <#if providerCount == 1>grid-cols-1<#elseif providerCount == 2>grid-cols-2<#else>grid-cols-3</#if> gap-3 animate-slide-up delay-600">
                        <#list social.providers as p>
                            <a id="social-${p.alias}"
                               href="${p.loginUrl}"
                               class="flex items-center justify-center gap-2.5 py-3 px-4 rounded-xl bg-white/70 border border-orange-100 hover:border-orange-300 hover:bg-orange-50/80 hover:-translate-y-0.5 transition-all duration-300 group">
                                <#if p.alias == "google" || (p.providerId!'') == "google">
                                    <svg class="w-5 h-5 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                                        <path fill="#EA4335"
                                              d="M5.266 9.765C6.199 6.939 8.854 4.909 12 4.909c1.691 0 3.218.6 4.418 1.582L19.91 3C17.782 1.145 15.055 0 12 0 7.27 0 3.198 2.698 1.24 6.65l4.026 3.115z" />
                                        <path fill="#34A853"
                                              d="M16.041 18.013A7.461 7.461 0 0112 19.091c-3.134 0-5.781-2.014-6.723-4.823l-4.04 3.067C3.193 21.294 7.265 24 12 24c2.933 0 5.735-1.043 7.834-3l-3.793-2.987z" />
                                        <path fill="#4A90D9"
                                              d="M19.834 21c2.195-2.048 3.62-5.097 3.62-9 0-.71-.109-1.473-.273-2.182H12v4.637h6.436c-.317 1.559-1.17 2.766-2.395 3.558L19.834 21z" />
                                        <path fill="#FBBC05"
                                              d="M5.277 14.268A7.12 7.12 0 014.909 12c0-.782.125-1.533.357-2.235L1.24 6.65A11.934 11.934 0 000 12c0 1.92.445 3.73 1.237 5.335l4.04-3.067z" />
                                    </svg>
                                <#elseif p.alias == "apple" || (p.providerId!'') == "apple">
                                    <svg class="w-5 h-5 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                                        <path fill="#000"
                                              d="M16.365 1.43c0 1.14-.493 2.27-1.177 3.08-.744.9-1.99 1.57-2.987 1.57-.18 0-.36-.02-.53-.06.02-.18.04-.39.04-.56 0-1.12.535-2.22 1.235-3.03.76-.87 2.04-1.56 3.02-1.57.03.18.05.37.05.55h-.001zM20.498 17.58c-.32.72-.473 1.04-.884 1.68-.573.9-1.38 2.02-2.38 2.03-.89.01-1.12-.58-2.33-.57-1.21.01-1.46.58-2.35.57-1-.01-1.76-1.03-2.33-1.93-1.6-2.52-1.77-5.49-.78-7.07.7-1.11 1.83-1.77 2.89-1.77 1.08 0 1.76.58 2.65.58.86 0 1.39-.58 2.63-.58.91 0 1.91.49 2.6 1.34-2.29 1.25-1.92 4.52.3 5.39v.01z" />
                                    </svg>
                                <#elseif p.alias?lower_case?contains("microsoft") || p.alias?lower_case?contains("oidc") || p.alias?lower_case?contains("entra") || (p.providerId!'')?lower_case == "microsoft">
                                    <svg class="w-5 h-5 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
                                        <path fill="#F25022" d="M1 1h10.5v10.5H1z" />
                                        <path fill="#7FBA00" d="M12.5 1H23v10.5H12.5z" />
                                        <path fill="#00A4EF" d="M1 12.5h10.5V23H1z" />
                                        <path fill="#FFB900" d="M12.5 12.5H23V23H12.5z" />
                                    </svg>
                                <#else>
                                    <svg class="w-5 h-5 shrink-0 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" aria-hidden="true">
                                        <path stroke-linecap="round"
                                              stroke-linejoin="round"
                                              stroke-width="2"
                                              d="M11 16l-4-4m0 0l4-4m-4 4h14m-5 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h7a3 3 0 013 3v1" />
                                    </svg>
                                </#if>
                                <span class="<#if providerCount lte 2>text-sm<#else>text-xs hidden sm:inline</#if> font-semibold text-amber-800">
                                    <#if providerCount == 1>Continue with ${p.displayName!p.alias}<#else>${p.displayName!p.alias}</#if>
                                </span>
                            </a>
                        </#list>
                    </div>
                </#if>
     </#if>
</@layout.registrationLayout>