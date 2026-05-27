function togglePasswordVisibility(inputId) {
    var passwordInput = document.getElementById(inputId);
    var toggleText = event.target;

    if (passwordInput.type === "password") {
        passwordInput.type = "text";
        toggleText.innerHTML = "Hide";
    } else {
        passwordInput.type = "password";
        toggleText.innerHTML = "Show";
    }
}