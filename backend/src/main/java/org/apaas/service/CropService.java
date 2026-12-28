package org.apaas.service;

import java.util.List;
import org.apaas.model.Crop;
import org.apaas.repository.CropRepository;
import org.springframework.stereotype.Service;

@Service
public class CropService {

    private final CropRepository cropRepository;

    public CropService(CropRepository cropRepository) {
        this.cropRepository = cropRepository;
    }

    public List<Crop> getActiveCrops() {
        return cropRepository.findByIsActiveTrueOrderByCropNameAsc();
    }
}
