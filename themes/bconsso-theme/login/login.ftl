    <#import "template.ftl" as layout>
        <@layout.registrationLayout displayInfo=false; section>
            <#if section=="form">
                <!-- Form -->
                <form id="kc-form-login" class="space-y-5" action="${url.loginAction}" novalidate method="post">
                    <!-- Email -->
                    <div class="animate-slide-up delay-200">
                        <label class="text-xs font-semibold text-amber-700 uppercase tracking-wider mb-1.5 block">Email</label>
                        <div class="relative focus-ring rounded-xl transition-shadow duration-300">
                            <span class="absolute left-4 top-1/2 -translate-y-1/2 text-amber-400">
                                <svg class="w-[18px] h-[18px]"
                                     fill="none"
                                     stroke="currentColor"
                                     viewBox="0 0 24 24">
                                    <path stroke-linecap="round"
                                          stroke-linejoin="round"
                                          stroke-width="2"
                                          d="M16 12a4 4 0 10-8 0 4 4 0 008 0zm0 0v1.5a2.5 2.5 0 005 0V12a9 9 0 10-9 9m4.5-1.206a8.959 8.959 0 01-4.5 1.207" />
                                </svg>
                            </span>
                            <input id="emailInput"
                                   type="email"
                                   name="username"
                                   value="${(login.username!'')}"
                                   placeholder="you@company.com"
                                   class="w-full pl-11 pr-11 py-3.5 rounded-xl bg-white/70 border-2 border-orange-100 focus:border-orange-400 focus:bg-white outline-none text-amber-900 placeholder-amber-300 text-sm font-medium transition-all duration-300"
                                   autocomplete="email" />
                        </div>
                        <p id="emailError" class="text-xs text-rose-400 mt-1 ml-1 hidden">
                            Please enter a valid email address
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
     </#if>
</@layout.registrationLayout>