/*
 * File: frontend/js/navigation.js
 * Purpose: Navigation behavior for APAAS.
 */

document.addEventListener("DOMContentLoaded", () => {

    const currentPage =
        window.location.pathname.split("/").pop();

    // Highlight the active navigation link.
    const navigationLinks =
        document.querySelectorAll(".sidebar nav a, .site-nav a");

    navigationLinks.forEach(link => {
        const linkPage =
            link.getAttribute("href")?.split("/").pop();

        if (linkPage === currentPage) {
            link.classList.add("active");
        }
    });

    // Mobile navigation toggle.
    const menuButton =
        document.querySelector(".menu-toggle");

    const siteNavigation =
        document.querySelector(".site-nav");

    if (menuButton && siteNavigation) {
        menuButton.addEventListener("click", () => {
            const isOpen =
                siteNavigation.classList.toggle("open");

            menuButton.setAttribute(
                "aria-expanded",
                String(isOpen)
            );
        });
    }

});