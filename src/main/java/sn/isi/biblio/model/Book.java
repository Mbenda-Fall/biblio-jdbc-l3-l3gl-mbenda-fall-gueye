package sn.isi.biblio.model;

public class Book {

    private int id;
    private String isbn;
    private String title;
    private Integer publicationYear;
    private String publisher;
    private Integer pageCount;
    private int totalCopies;
    private int availableCopies;
    private Category category;
    private Author author;

    public Book() {
    }

    public Book(String isbn, String title, Integer publicationYear, String publisher, Integer pageCount,
                int totalCopies, Category category, Author author) {
        this.isbn = isbn;
        this.title = title;
        this.publicationYear = publicationYear;
        this.publisher = publisher;
        this.pageCount = pageCount;
        this.totalCopies = totalCopies;
        this.availableCopies = totalCopies;
        this.category = category;
        this.author = author;
    }

    // TODO : getters, setters, toString()
}
