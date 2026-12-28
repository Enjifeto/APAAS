
#ifndef APAAS_ANALYSIS_ENGINE_H
#define APAAS_ANALYSIS_ENGINE_H

#include <string>
#include <vector>

// The condition can have four different states.
enum class ObservationState
{
    Observed,
    Absent,
    Unknown,
    NotApplicable
};

// One observation supplied by the farmer.
struct Observation
{
    std::string name;
    ObservationState state;
};

// One condition belonging to an agricultural rule.
struct RuleCondition
{
    std::string name;
    int weight;
};

// A possible agricultural problem and its conditions.
struct AgriculturalRule
{
    int ruleId;
    std::string problemName;
    std::vector<RuleCondition> conditions;
};

// Result produced by the analysis engine.
struct AnalysisResult
{
    int ruleId;
    std::string problemName;
    double matchScore;
    double evidenceCoverage;
};

// The engine evaluates farmer observations against rules.
class AnalysisEngine
{
public:
    AnalysisResult analyze(
        const AgriculturalRule& rule,
        const std::vector<Observation>& observations
    );
};

#endif
