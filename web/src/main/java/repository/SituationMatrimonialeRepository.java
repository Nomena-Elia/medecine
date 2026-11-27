package main.java.repository;

import main.java.model.SituationMatrimonialeModel;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SituationMatrimonialeRepository
        extends JpaRepository<SituationMatrimonialeModel, Integer> {
}
