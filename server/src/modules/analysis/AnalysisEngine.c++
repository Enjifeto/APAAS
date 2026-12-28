
#include "AnalysisEngine.h"

#include <stdexcept>

AnalysisResult AnalysisEngine::analyze(
    const AgriculturalRule& rule,
    const std::vector<Observation>& observations)
{
    double totalApplicableWeight = 0;
    double matchedWeight = 0;
    double totalRuleWeight = 0;

    // Examine every condition in the agricultural rule.
    for (const RuleCondition& condition : rule.conditions)
    {
        if (condition.weight < 0)
        {
            throw std::invalid_argument("Rule weights cannot be negative.");
        }

        totalRuleWeight += condition.weight;

        // Find the farmer's observation for this condition.
        bool found = false;

        for (const Observation& observation : observations)
        {
            if (observation.name == condition.name)
            {
                found = true;

                // Unknown or not applicable observations
                // must not be treated as negative evidence.
                if (observation.state == ObservationState::Unknown ||
                    observation.state == ObservationState::NotApplicable)
                {
                    break;
                }

                totalApplicableWeight += condition.weight;

                if (observation.state == ObservationState::Observed)
                {
                    matchedWeight += condition.weight;
                }

                break;
            }
        }

        // An unreported condition remains unknown.
        (void)found;
    }

    double matchScore = 0;
    double evidenceCoverage = 0;

    if (totalApplicableWeight > 0)
    {
        matchScore =
            (matchedWeight / totalApplicableWeight) * 100.0;
    }

    if (totalRuleWeight > 0)
    {
        evidenceCoverage =
            (totalApplicableWeight / totalRuleWeight) * 100.0;
    }

    return {
        rule.ruleId,
        rule.problemName,
        matchScore,
        evidenceCoverage
    };
}
