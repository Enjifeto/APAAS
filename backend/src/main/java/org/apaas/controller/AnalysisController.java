package org.apaas.controller;

import org.apaas.dto.AnalysisRequest;
import org.apaas.dto.AnalysisResponse;
import org.apaas.service.AnalysisService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/analysis")
public class AnalysisController {

    private final AnalysisService analysisService;

    public AnalysisController(AnalysisService analysisService) {
        this.analysisService = analysisService;
    }

    @PostMapping("/evaluate")
    public AnalysisResponse evaluate(@RequestBody AnalysisRequest request) {
        return analysisService.analyze(request);
    }
}
