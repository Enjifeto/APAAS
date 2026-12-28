package org.apaas.repository;

import java.util.List;
import org.apaas.model.Crop;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CropRepository extends JpaRepository<Crop, Integer> {

    List<Crop> findByIsActiveTrueOrderByCropNameAsc();
}
