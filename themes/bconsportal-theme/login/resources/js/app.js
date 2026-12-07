document.addEventListener("DOMContentLoaded", () => {
    const passInput = document.getElementById("passInput");
    const togglePass = document.getElementById("togglePass");

    if (passInput && togglePass) {
        togglePass.addEventListener("click", () => {
            passInput.type =
                passInput.type === "password" ? "text" : "password";
        });
    }
});