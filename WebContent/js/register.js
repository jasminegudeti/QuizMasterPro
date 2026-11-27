// ==========================================================================
// QuizMaster Pro — Registration form client-side validation
// ==========================================================================

document.addEventListener('DOMContentLoaded', function () {
    var form = document.getElementById('registerForm');
    if (!form) return;

    var nameInput = document.getElementById('name');
    var emailInput = document.getElementById('email');
    var passwordInput = document.getElementById('password');
    var confirmInput = document.getElementById('confirmPassword');

    function showError(input, message) {
        var errorEl = document.getElementById(input.id + 'Error');
        if (errorEl) errorEl.textContent = message || '';
    }

    function validateName() {
        var value = nameInput.value.trim();
        if (value.length < 3) {
            showError(nameInput, 'Name must be at least 3 characters.');
            return false;
        }
        showError(nameInput, '');
        return true;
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
        var value = passwordInput.value;
        if (value.length < 6) {
            showError(passwordInput, 'Password must be at least 6 characters.');
            return false;
        }
        showError(passwordInput, '');
        return true;
    }

    function validateConfirm() {
        if (confirmInput.value !== passwordInput.value) {
            showError(confirmInput, 'Passwords do not match.');
            return false;
        }
        showError(confirmInput, '');
        return true;
    }

    nameInput.addEventListener('blur', validateName);
    emailInput.addEventListener('blur', validateEmail);
    passwordInput.addEventListener('blur', validatePassword);
    confirmInput.addEventListener('blur', validateConfirm);

    form.addEventListener('submit', function (e) {
        var valid = [
            validateName(),
            validateEmail(),
            validatePassword(),
            validateConfirm()
        ].every(Boolean);

        if (!valid) {
            e.preventDefault();
        }
    });
});
