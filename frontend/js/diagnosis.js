/*
 * File: frontend/js/diagnosis.js
 * Purpose: Display rule-based agricultural diagnosis results.
 */

document.addEventListener("DOMContentLoaded", () => {

    const diagnosisForm =
        document.getElementById("diagnosisForm");

    const observationSelect =
        document.getElementById("observationSelect");

    const diagnosisResults =
        document.getElementById("diagnosisResults");

    const diagnosisStatus =
        document.getElementById("diagnosisStatus");

    // Load observations available for diagnosis.
    async function loadObservations() {
        if (!observationSelect) return;

        try {
            const observations = await API.get("/observations");

            observationSelect.innerHTML =
                '<option value="">Select an observation</option>';

            observations.forEach(observation => {
                const option = document.createElement("option");

                option.value = observation.id;

                option.textContent =
                    `${observation.cropName} - ${observation.observedAt}`;

                observationSelect.appendChild(option);
            });

        } catch (error) {
            console.error("Could not load observations:", error);
        }
    }

    // Display diagnosis results.
    function displayResults(results) {
        diagnosisResults.replaceChildren();

        if (!results || results.length === 0) {
            const message = document.createElement("p");
            message.textContent = "No matching problems were found.";
            diagnosisResults.appendChild(message);
            return;
        }

        results.forEach(result => {
            const card = document.createElement("article");
            card.className = "diagnosis-card";

            const title = document.createElement("h3");
            title.textContent = result.problemName;

            const score = document.createElement("p");
            score.textContent =
                `Rule match score: ${result.matchScore}%`;

            const explanation = document.createElement("p");
            explanation.textContent =
                result.explanation || "No explanation provided.";

            card.append(title, score, explanation);

            diagnosisResults.appendChild(card);
        });
    }

    // Submit diagnosis request.
    if (diagnosisForm) {
        diagnosisForm.addEventListener("submit", async event => {
            event.preventDefault();

            const observationId =
                Number(observationSelect.value);

            if (!observationId) {
                diagnosisStatus.textContent =
                    "Please select an observation.";
                return;
            }

            try {
                diagnosisStatus.textContent =
                    "Analyzing observation...";

                const result = await API.post("/diagnoses", {
                    observationId
                });

                displayResults(result.results);

                diagnosisStatus.textContent =
                    "Analysis completed successfully.";

            } catch (error) {
                diagnosisStatus.textContent =
                    error.message || "Diagnosis failed.";

                console.error("Diagnosis error:", error);
            }
        });
    }

    loadObservations();
});