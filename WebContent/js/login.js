// ==========================================================================
// QuizMaster Pro — Login form client-side validation
// ==========================================================================

document.addEventListener('DOMContentLoaded', function () {
    var form = document.getElementById('loginForm');
    if (!form) return;

    var emailInput = document.getElementById('email');
    var passwordInput = document.getElementById('password');

    function showError(input, message) {
        var errorEl = document.getElementById(input.id + 'Error');
        if (errorEl) errorEl.textContent = message || '';
    }

    function validateEmail() {
        var value = emailInput.value.trim();
        var re = /^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$/;
        if (!re.test(value)) {
            showError(emailInput, 'Please enter a valid email address.');
            return false;
        }
        showError(emailInput, '');
        return true;
    }

    function validatePassword() {
        if (passwordInput.value.trim().length === 0) {
            showError(passwordInput, 'Password is required.');
            return false;
        }
        showError(passwordInput, '');
        return true;
    }

    emailInput.addEventListener('blur', validateEmail);
    passwordInput.addEventListener('blur', validatePassword);

    form.addEventListener('submit', function (e) {
        var valid = [validateEmail(), validatePassword()].every(Boolean);
        if (!valid) {
            e.preventDefault();
        }
    });
});
