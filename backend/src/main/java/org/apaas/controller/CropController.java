package org.apaas.controller;

import java.util.List;
import org.apaas.model.Crop;
import org.apaas.service.CropService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/crops")
public class CropController {

    private final CropService cropService;

    public CropController(CropService cropService) {
        this.cropService = cropService;
    }

    @GetMapping
    public List<Crop> listActiveCrops() {
        return cropService.getActiveCrops();
    }
}
