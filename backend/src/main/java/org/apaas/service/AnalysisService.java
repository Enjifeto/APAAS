package org.apaas.service;

import java.util.Collections;
import java.util.List;
import org.apaas.dto.AnalysisRequest;
import org.apaas.dto.AnalysisRequest.ObservationDto;
import org.apaas.dto.AnalysisRequest.RuleConditionDto;
import org.apaas.dto.AnalysisResponse;
import org.apaas.model.ObservationState;
import org.springframework.stereotype.Service;

/**
 * Evaluates farmer symptom observations against weighted agricultural rules.
 * Ported directly from legacy C++ AnalysisEngine.c++.
 */
@Service
public class AnalysisService {

    public AnalysisResponse analyze(AnalysisRequest request) {
        if (request == null) {
            throw new IllegalArgumentException("Analysis request cannot be null.");
        }

        List<RuleConditionDto> conditions = request.getConditions() == null
                ? Collections.emptyList()
                : request.getConditions();

        List<ObservationDto> observations = request.getObservations() == null
                ? Collections.emptyList()
                : request.getObservations();

        double totalApplicableWeight = 0.0;
        double matchedWeight = 0.0;
        double totalRuleWeight = 0.0;

        for (RuleConditionDto condition : conditions) {
            if (condition.getWeight() < 0) {
                throw new IllegalArgumentException("Rule weights cannot be negative.");
            }

            totalRuleWeight += condition.getWeight();

            for (ObservationDto observation : observations) {
                if (observation.getName() != null && observation.getName().equals(condition.getName())) {
                    ObservationState state = observation.getState();

                    // Unknown or not applicable observations must not be treated as negative evidence.
                    if (state == null || state == ObservationState.UNKNOWN || state == ObservationState.NOT_APPLICABLE) {
                        break;
                    }

                    totalApplicableWeight += condition.getWeight();

                    if (state == ObservationState.OBSERVED) {
                        matchedWeight += condition.getWeight();
                    }
                    break;
                }
            }
        }

        double matchScore = totalApplicableWeight > 0.0
                ? (matchedWeight / totalApplicableWeight) * 100.0
                : 0.0;

        double evidenceCoverage = totalRuleWeight > 0.0
                ? (totalApplicableWeight / totalRuleWeight) * 100.0
                : 0.0;

        return new AnalysisResponse(
                request.getRuleId(),
                request.getProblemName(),
                matchScore,
                evidenceCoverage
        );
    }
}
