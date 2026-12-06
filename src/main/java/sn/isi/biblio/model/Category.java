package sn.isi.biblio.model;

public class Category {

    private int id;
    private String label;

    public Category() {
    }

    public Category(String label) {
        this.label = label;
    }

    public Category(int id, String label) {
        this.id = id;
        this.label = label;
    }

    // TODO : getters, setters, toString()
}
