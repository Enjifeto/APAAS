package org.apaas.dto;

import java.util.List;
import org.apaas.model.ObservationState;

public class AnalysisRequest {

    private int ruleId;
    private String problemName;
    private List<RuleConditionDto> conditions;
    private List<ObservationDto> observations;

    public AnalysisRequest() {
    }

    public int getRuleId() {
        return ruleId;
    }

    public void setRuleId(int ruleId) {
        this.ruleId = ruleId;
    }

    public String getProblemName() {
        return problemName;
    }

    public void setProblemName(String problemName) {
        this.problemName = problemName;
    }

    public List<RuleConditionDto> getConditions() {
        return conditions;
    }

    public void setConditions(List<RuleConditionDto> conditions) {
        this.conditions = conditions;
    }

    public List<ObservationDto> getObservations() {
        return observations;
    }

    public void setObservations(List<ObservationDto> observations) {
        this.observations = observations;
    }

    public static class RuleConditionDto {
        private String name;
        private int weight;

        public RuleConditionDto() {
        }

        public RuleConditionDto(String name, int weight) {
            this.name = name;
            this.weight = weight;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public int getWeight() {
            return weight;
        }

        public void setWeight(int weight) {
            this.weight = weight;
        }
    }

    public static class ObservationDto {
        private String name;
        private ObservationState state;

        public ObservationDto() {
        }

        public ObservationDto(String name, ObservationState state) {
            this.name = name;
            this.state = state;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public ObservationState getState() {
            return state;
        }

        public void setState(ObservationState state) {
            this.state = state;
        }
    }
}
