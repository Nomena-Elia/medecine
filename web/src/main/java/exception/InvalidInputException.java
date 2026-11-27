package main.java.exception;

import java.util.Map;

public class InvalidInputException extends Exception {
    private Map<String, String> errors;

    public Map<String, String> getErrors() {
        return errors;
    }

    public void setErrors(Map<String, String> errors) {
        this.errors = errors;
    }

    public InvalidInputException(Map<String, String> errors) {
        super();
        setErrors(errors);
    }
}
