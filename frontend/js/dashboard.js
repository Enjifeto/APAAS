/*
 * File: frontend/js/dashboard.js
 * Purpose: Display APAAS dashboard statistics.
 */

document.addEventListener("DOMContentLoaded", async () => {

    const farmCount = document.getElementById("farmCount");
    const fieldCount = document.getElementById("fieldCount");
    const cropCount = document.getElementById("cropCount");
    const observationCount =
        document.getElementById("observationCount");

    async function loadDashboard() {
        try {
            const summary = await API.get("/dashboard/summary");

            if (farmCount) {
                farmCount.textContent = summary.totalFarms ?? 0;
            }

            if (fieldCount) {
                fieldCount.textContent = summary.totalFields ?? 0;
            }

            if (cropCount) {
                cropCount.textContent = summary.activeCrops ?? 0;
            }

            if (observationCount) {
                observationCount.textContent =
                    summary.totalObservations ?? 0;
            }

        } catch (error) {
            console.error("Dashboard loading error:", error);

            if (farmCount) farmCount.textContent = "-";
            if (fieldCount) fieldCount.textContent = "-";
            if (cropCount) cropCount.textContent = "-";
            if (observationCount) observationCount.textContent = "-";
        }
    }

    loadDashboard();
});