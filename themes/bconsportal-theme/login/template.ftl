<#-- themes /my-theme/login/templates/template.ftl -->
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
        <!DOCTYPE html>
        <html>
        <head>
            <meta charset="utf-8">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <title>BCONS PORTAL</title>
            <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
            <title>${msg("loginTitle",(realm.displayName!''))}</title>
            <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
            <title>SSO BCON</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet" />
            <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous">
            <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.3.1/css/all.css" integrity="sha384-mzrmE5qonljUremFsqc01SB46JvROS7bZs3IO2EmfFsd15uHvIt+Y8vEf7N7fWAU" crossorigin="anonymous">
            <link rel="stylesheet" type="text/css" href="styles.css">
            <link rel="icon" href="https://bcons.com.vn/wp-content/uploads/2021/04/cropped-Cawqewqeqwewqpture-32x32.png" sizes="32x32" />
        </head>
        <body>
            <div class="container">
                <div class="d-flex justify-content-center h-100">
                    <div class="card">
                        <div class="card-header">
                            <h3>Sign In</h3>
                            <div class="d-flex justify-content-end social_icon">
                                <span><i class="fab fa-facebook-square"></i></span>
                                <span><i class="fab fa-google-plus-square"></i></span>
                                <span><i class="fab fa-twitter-square"></i></span>
                            </div>
                        </div>
                        <div class="card-body">
                            <div id="kc-container">
                                <#if displayMessage && message?has_content>
                                    <div class="alert alert-${message.type}">
                                        ${kcSanitize(message.summary)?no_esc}
                                    </div>
                                </#if>
                                <#nested "form">
                                <#if displayInfo>
                                    <div id="kc-info">
                                        <#nested "info">
                                    </div>
                                </#if>
                            </div>
                        </div>
                        <div class="card-footer">
                            <div class="d-flex justify-content-center links">
                                Don't have an account?<a href="#">Sign Up</a>
                            </div>
                            <div class="d-flex justify-content-center">
                                <a href="#">Forgot your password?</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
        </body>
    </html>
</#macro>