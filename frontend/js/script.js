/*
 * File: frontend/js/script.js
 * Purpose: General APAAS frontend initialization.
 */

document.addEventListener("DOMContentLoaded", () => {

    console.log("APAAS frontend initialized.");

    // Set the current year in footer elements.
    const yearElements =
        document.querySelectorAll(".current-year");

    yearElements.forEach(element => {
        element.textContent = new Date().getFullYear();
    });

    // Close mobile navigation after selecting a link.
    const siteNavigation =
        document.querySelector(".site-nav");

    if (siteNavigation) {
        siteNavigation.querySelectorAll("a").forEach(link => {
            link.addEventListener("click", () => {
                siteNavigation.classList.remove("open");
            });
        });
    }

    // Prevent accidental empty form submissions
    // when HTML validation is not sufficient.
    document.querySelectorAll("form").forEach(form => {
        form.addEventListener("reset", () => {
            const status = form.parentElement
                ?.querySelector('[role="status"]');

            if (status) {
                status.textContent = "";
            }
        });
    });

});