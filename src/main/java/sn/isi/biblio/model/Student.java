package sn.isi.biblio.model;

public class Student {

    private int id;
    private String studentNumber;
    private String lastName;
    private String firstName;
    private String email;
    private String program;
    private String level;

    public Student() {
    }

    public Student(String studentNumber, String lastName, String firstName, String email,
                   String program, String level) {
        this.studentNumber = studentNumber;
        this.lastName = lastName;
        this.firstName = firstName;
        this.email = email;
        this.program = program;
        this.level = level;
    }

    // TODO : getters, setters, toString()
}
