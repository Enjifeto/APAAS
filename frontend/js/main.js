/*
 * File: frontend/js/main.js
 * Purpose: Common frontend utilities for APAAS.
 */

// Display a message in a page element.
function showMessage(elementId, message, type = "info") {
    const element = document.getElementById(elementId);

    if (!element) return;

    element.textContent = message;
    element.dataset.type = type;
}

// Format a date for display.
function formatDate(dateValue) {
    if (!dateValue) return "-";

    const date = new Date(dateValue);

    if (Number.isNaN(date.getTime())) {
        return "-";
    }

    return date.toLocaleDateString();
}

// Format a number.
function formatNumber(value, decimalPlaces = 2) {
    const number = Number(value);

    if (!Number.isFinite(number)) {
        return "-";
    }

    return number.toFixed(decimalPlaces);
}

// Confirm an action before continuing.
function confirmAction(message) {
    return window.confirm(message);
}

// Display a basic page error.
function showError(message) {
    console.error(message);
}

// Handle the public contact form.
document.addEventListener("DOMContentLoaded", () => {

    const contactForm =
        document.getElementById("contactForm");

    if (contactForm) {
        contactForm.addEventListener("submit", async event => {
            event.preventDefault();

            const formData = new FormData(contactForm);

            const messageData = {
                name: formData.get("name").trim(),
                email: formData.get("email").trim(),
                subject: formData.get("subject").trim(),
                message: formData.get("message").trim()
            };

            const status =
                document.getElementById("contactStatus");

            try {
                status.textContent = "Sending message...";

                await API.post("/contact", messageData);

                status.textContent =
                    "Your message has been submitted.";

                contactForm.reset();

            } catch (error) {
                status.textContent =
                    error.message || "Unable to send your message.";
            }
        });
    }
});