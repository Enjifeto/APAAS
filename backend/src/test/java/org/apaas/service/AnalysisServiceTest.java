package org.apaas.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.util.List;
import org.apaas.dto.AnalysisRequest;
import org.apaas.dto.AnalysisRequest.ObservationDto;
import org.apaas.dto.AnalysisRequest.RuleConditionDto;
import org.apaas.dto.AnalysisResponse;
import org.apaas.model.ObservationState;
import org.junit.jupiter.api.Test;

class AnalysisServiceTest {

    private final AnalysisService analysisService = new AnalysisService();

    @Test
    void evaluatesIllustrativeRuleExcludingUnknownObservations() {
        // Mirrors legacy server/src/modules/analysis/demo.c++
        AnalysisRequest request = new AnalysisRequest();
        request.setRuleId(1);
        request.setProblemName("Illustrative Crop Condition");
        request.setConditions(List.of(
                new RuleConditionDto("Yellow Leaves", 30),
                new RuleConditionDto("Wet Soil", 40),
                new RuleConditionDto("Slow Growth", 30)
        ));
        request.setObservations(List.of(
                new ObservationDto("Yellow Leaves", ObservationState.OBSERVED),
                new ObservationDto("Wet Soil", ObservationState.ABSENT),
                new ObservationDto("Slow Growth", ObservationState.UNKNOWN)
        ));

        AnalysisResponse response = analysisService.analyze(request);

        assertEquals(1, response.getRuleId());
        assertEquals("Illustrative Crop Condition", response.getProblemName());
        assertEquals((30.0 / 70.0) * 100.0, response.getMatchScore(), 0.01);
        assertEquals(70.0, response.getEvidenceCoverage(), 0.01);
    }

    @Test
    void rejectsNegativeConditionWeight() {
        AnalysisRequest request = new AnalysisRequest();
        request.setRuleId(2);
        request.setProblemName("Invalid Rule");
        request.setConditions(List.of(new RuleConditionDto("Yellow Leaves", -10)));
        request.setObservations(List.of());

        assertThrows(IllegalArgumentException.class, () -> analysisService.analyze(request));
    }
}
