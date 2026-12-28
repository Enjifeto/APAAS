package org.apaas.dto;

public class AnalysisResponse {

    private int ruleId;
    private String problemName;
    private double matchScore;
    private double evidenceCoverage;

    public AnalysisResponse() {
    }

    public AnalysisResponse(int ruleId, String problemName, double matchScore, double evidenceCoverage) {
        this.ruleId = ruleId;
        this.problemName = problemName;
        this.matchScore = matchScore;
        this.evidenceCoverage = evidenceCoverage;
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

    public double getMatchScore() {
        return matchScore;
    }

    public void setMatchScore(double matchScore) {
        this.matchScore = matchScore;
    }

    public double getEvidenceCoverage() {
        return evidenceCoverage;
    }

    public void setEvidenceCoverage(double evidenceCoverage) {
        this.evidenceCoverage = evidenceCoverage;
    }
}
