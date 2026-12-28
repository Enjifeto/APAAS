
#include <iostream>
#include <vector>

#include "AnalysisEngine.h"

int main()
{
    // 1. Create an illustrative agricultural rule.
    AgriculturalRule rule;

    rule.ruleId = 1;
    rule.problemName = "Illustrative Crop Condition";

    rule.conditions = {
        {"Yellow Leaves", 30},
        {"Wet Soil", 40},
        {"Slow Growth", 30}
    };

    // 2. Receive observations from a farmer.
    std::vector<Observation> farmerObservations = {
        {"Yellow Leaves", ObservationState::Observed},
        {"Wet Soil", ObservationState::Absent},
        {"Slow Growth", ObservationState::Unknown}
    };

    // 3. Create the analysis engine.
    AnalysisEngine engine;

    // 4. Analyze the observations.
    AnalysisResult result =
        engine.analyze(rule, farmerObservations);

    // 5. Display the result.
    std::cout << "\n========== APAAS ANALYSIS ==========\n";

    std::cout << "Possible problem: "
              << result.problemName << '\n';

    std::cout << "Rule-match score: "
              << result.matchScore << "%\n";

    std::cout << "Evidence coverage: "
              << result.evidenceCoverage << "%\n";

    std::cout << "\nImportant:\n";
    std::cout << "This is an illustrative rule, not a real diagnosis.\n";

    std::cout << "===================================\n";

    return 0;
}
