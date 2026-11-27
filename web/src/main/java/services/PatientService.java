package main.java.services;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.hibernate.Hibernate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import main.java.exception.InvalidInputException;
import main.java.model.PatientModel;
import main.java.model.SexeModel;
import main.java.model.SituationMatrimonialeModel;
import main.java.repository.PatientRepository;
import main.java.repository.SexeRepository;
import main.java.repository.SituationMatrimonialeRepository;

@Service 
public class PatientService {
    private final PatientRepository patientRepository;
    private final SexeRepository sexeRepository;
    private final SituationMatrimonialeRepository situationMatrimonialeRepository;
    public PatientService(PatientRepository patientRepository, SexeRepository sexeRepository,
            SituationMatrimonialeRepository situationMatrimonialeRepository) {
        this.patientRepository = patientRepository;
        this.sexeRepository = sexeRepository;
        this.situationMatrimonialeRepository = situationMatrimonialeRepository;
    }

    public List<PatientModel> findAll() {
        return patientRepository.findAllLib();
    }

    public List<SexeModel> findAllSexe() {
        return sexeRepository.findAll();
    }

    public List<SituationMatrimonialeModel> findAllSituation() {
        return situationMatrimonialeRepository.findAll();
    }

    @Transactional 
    public PatientModel save(PatientModel patient) {
        return patientRepository.save(patient);
    }

    @Transactional 
    public PatientModel findById(Integer id) {
        PatientModel found = patientRepository.findById(id).orElse(null);
        Hibernate.initialize(found.getSexe());
        Hibernate.initialize(found.getSituationMatrimoniale());
        found.getSituationMatrimoniale().getId();
        return found;
    }

    public void delete(Integer id) {
        patientRepository.deleteById(id);
    }

    public void validatePatient(PatientModel input) throws InvalidInputException {
        Map<String, String> errors = new HashMap<>();
        if(input.getDateNaissance() == null) {
            errors.put("date_naissance", "La date de naissance est requise");
        }
        if(input.getNom() == null) {
            errors.put("nom", "Le nom est requis");
        }
        if(input.getPrenom() == null) {
            errors.put("prenom", "Le prenom est requis");
        }
        if(input.getSexe() == null || input.getSexe().getId() == null) {
            errors.put("sexe", "Le sexe est requis");
        }
        if(input.getSituationMatrimoniale() == null || input.getSituationMatrimoniale().getId() == null) {
            errors.put("situation", "La situation matrimoniale est requise");
        }
        if(!errors.isEmpty()) {
            throw new InvalidInputException(errors);
        }
    }

}
