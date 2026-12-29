/*
 * File: frontend/js/auth.js
 * Purpose: Authentication interface for APAAS.
 */

document.addEventListener("DOMContentLoaded", () => {

    const loginForm = document.getElementById("loginForm");
    const registerForm = document.getElementById("registerForm");

    // LOGIN
    if (loginForm) {
        loginForm.addEventListener("submit", async (event) => {
            event.preventDefault();

            const email = document.getElementById("email").value.trim();
            const password = document.getElementById("password").value;

            const status = document.getElementById("loginStatus");

            try {
                status.textContent = "Signing in...";

                const result = await API.post("/auth/login", {
                    email,
                    password
                });

                status.textContent = "Login successful.";

                // The backend should establish a secure session.
                window.location.href = "../dashboard/overview.html";

            } catch (error) {
                status.textContent = error.message || "Login failed.";
            }
        });
    }

    // REGISTRATION
    if (registerForm) {
        registerForm.addEventListener("submit", async (event) => {
            event.preventDefault();

            const fullName =
                document.getElementById("fullName").value.trim();

            const email =
                document.getElementById("email").value.trim();

            const password =
                document.getElementById("password").value;

            const confirmPassword =
                document.getElementById("confirmPassword").value;

            const status =
                document.getElementById("registerStatus");

            if (password !== confirmPassword) {
                status.textContent = "Passwords do not match.";
                return;
            }

            try {
                status.textContent = "Creating account...";

                await API.post("/auth/register", {
                    fullName,
                    email,
                    password
                });

                status.textContent = "Registration successful.";

                registerForm.reset();

            } catch (error) {
                status.textContent =
                    error.message || "Registration failed.";
            }
        });
    }
});

// LOGOUT
async function logout() {
    try {
        await API.post("/auth/logout", {});
    } catch (error) {
        console.error("Logout error:", error);
    }

    window.location.href = "../auth/login.html";
}