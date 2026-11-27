package main.java.controllers;

import java.util.List;

import org.springframework.context.ApplicationContext;

import griffin.mvc.annotation.Controller;
import griffin.mvc.annotation.UrlMapping;
import griffin.mvc.annotation.WebApi;
import griffin.mvc.web.servlet.GriffinSession;
import griffin.mvc.web.servlet.ModelAndView;
import main.java.exception.InvalidInputException;
import main.java.model.PatientModel;
import main.java.services.PatientService;

@Controller 
public class PatientController {

    @UrlMapping(url = "/list")
    public ModelAndView list(ApplicationContext context) {
        ModelAndView mav = new ModelAndView();
        PatientService service = context.getBean(PatientService.class);
        mav.setViewName("patient/list");
        mav.addObject("list", service.findAll());
        return mav;
    }

    @UrlMapping(url = "/patients")
    @WebApi 
    public List<PatientModel> listApi(ApplicationContext context) {
        // ModelAndView mav = new ModelAndView();
        PatientService service = context.getBean(PatientService.class);
        return service.findAll();
    }

    @UrlMapping(url = "/form")
    public ModelAndView form(ApplicationContext context) {
        ModelAndView mav = new ModelAndView();
        PatientService service = context.getBean(PatientService.class);
        mav.setViewName("patient/form");
        mav.addObject("sexes", service.findAllSexe());
        mav.addObject("situations", service.findAllSituation());
        return mav;
    }

     @UrlMapping(url = "/form/{id}")
    public ModelAndView formUpdate(Integer id, ApplicationContext context, GriffinSession session) {
        ModelAndView mav = new ModelAndView();
        mav.setViewName("patient/form");
        PatientService service = context.getBean(PatientService.class);
        mav.addObject("sexes", service.findAllSexe());
        mav.addObject("situations", service.findAllSituation());
        PatientModel patient = service.findById(id);
        if(patient == null) {
            mav.setViewName("redirect:/list");
            session.setFlashAttribute("error", "Le patient n'existe pas");
            return mav;
        }
        mav.addObject("patient", patient);
        return mav;
    }

    @UrlMapping (url = "/patients", method = "POST")
    public ModelAndView save(ApplicationContext context, PatientModel patient, GriffinSession session) {
        ModelAndView mav = new ModelAndView();
        mav.setViewName("redirect:/list");
        PatientService service = context.getBean(PatientService.class);
        try {   
            service.validatePatient(patient);
        } catch(InvalidInputException e) {
            session.setFlashAttribute("errors", e.getErrors());
            session.setFlashAttribute("input", patient);
            if(patient.getId() == null) {
                mav.setViewName("redirect:/form");
                return mav;
            }
            mav.setViewName("redirect:/form/" + patient.getId());
            return mav;
        }
        service.save(patient);
        return mav;
    }

    @UrlMapping (url = "/patients/fiche/{id}")
    public ModelAndView info(Integer id, ApplicationContext context) {
        ModelAndView mav = new ModelAndView();
        mav.setViewName("patient/fiche");
        PatientService service = context.getBean(PatientService.class);
        mav.addObject("patient", service.findById(id));
        return mav;
    }

    @UrlMapping (url = "/patient/delete/{id}", method = "POST")
    public ModelAndView delete(Integer id, ApplicationContext context, GriffinSession session) {
        ModelAndView mav = new ModelAndView();
        PatientService service = context.getBean(PatientService.class);
        PatientModel patient = service.findById(id);
        mav.setViewName("redirect:/list");
        if(patient == null) {
            session.setFlashAttribute("error", "Le patient n'existe pas");
            return mav;
        }
        // mav.setViewName(null);
        service.delete(id);
        return mav;
    }

} 
