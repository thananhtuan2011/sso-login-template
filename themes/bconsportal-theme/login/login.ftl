<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
    <#if section == "form">

        <form id="kc-form-login" action="${url.loginAction}" method="post">

            <!-- Username -->
            <div class="input-group form-group">
                <div class="input-group-prepend">
                    <span class="input-group-text"><i class="fas fa-user"></i></span>
                </div>
                <input type="text"
                       id="username"
                       name="username"
                       class="form-control"
                       placeholder="${msg('username')}"
                       value="${(login.username!'')}"
                       autofocus
                       autocomplete="off"/>
            </div>

            <!-- Password -->
            <div class="input-group form-group">
                <div class="input-group-prepend">
                    <span class="input-group-text"><i class="fas fa-key"></i></span>
                </div>
                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       placeholder="${msg('password')}"
                       autocomplete="off"/>
            </div>

            <!-- Remember Me -->
            <#if realm.rememberMe && !usernameHidden??>
            <div class="row align-items-center remember">
                <input type="checkbox"
                       id="rememberMe"
                       name="rememberMe"
                       <#if login.rememberMe??>checked</#if>>
                <label for="rememberMe">${msg("rememberMe")}</label>
            </div>
            </#if>

            <!-- Hidden field b?t bu?c -->
            <input type="hidden"
                   name="credentialId"
                   <#if auth.selectedCredential?has_content>
                   value="${auth.selectedCredential}"
                   </#if>/>

            <!-- Hi?n l?i n?u sai tài kho?n/m?t kh?u -->
            <#if messagesPerField.existsError('username', 'password')>
            <div class="alert alert-danger">
                ${kcSanitize(messagesPerField.getFirstError('username', 'password'))?no_esc}
            </div>
            </#if>

            <!-- Submit -->
            <div class="form-group">
                <input type="submit"
                       value="${msg('doLogIn')}"
                       class="btn float-right login_btn"/>
            </div>

            <!-- Forgot password -->
            <#if realm.resetPasswordAllowed>
            <div class="text-center">
                <a href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a>
            </div>
            </#if>

        </form>

    </#if>
</@layout.registrationLayout>