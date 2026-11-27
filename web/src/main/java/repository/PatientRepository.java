package main.java.repository;

import main.java.model.PatientModel;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface PatientRepository extends JpaRepository<PatientModel, Integer> {
    @Query ("""
        SELECT pm FROM PatientModel pm 
        JOIN FETCH pm.sexe
        JOIN FETCH pm.situationMatrimoniale
        """)
    public List<PatientModel> findAllLib();

}
