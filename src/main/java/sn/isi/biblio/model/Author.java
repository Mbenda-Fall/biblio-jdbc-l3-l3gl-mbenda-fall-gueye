package sn.isi.biblio.model;

public class Author {

    private int id;
    private String lastName;
    private String firstName;
    private String nationality;

    public Author() {
    }

    public Author(String lastName, String firstName, String nationality) {
        this.lastName = lastName;
        this.firstName = firstName;
        this.nationality = nationality;
    }

    public Author(int id, String lastName, String firstName, String nationality) {
        this(lastName, firstName, nationality);
        this.id = id;
    }

    // TODO : getters, setters, toString()
}
