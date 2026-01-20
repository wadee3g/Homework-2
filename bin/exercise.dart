class Person {
  String? name;
  String? email;

  Person ( {this.name, this.email});
}

class Author extends Person {
  static int counter = 0;
  int id;
  Author(String name, String email) : id = ++ counter {
    super.name = name;
    super.email = email;
  }
}

class Book {
  String? name;
  String? iSBN;
  int? editionNumber;
  Author? author;

  Book(this.name, this.iSBN, this.editionNumber, this.author);
}

class Customer extends Person {
  List<Book> bookList = [];

  Customer({required String name, required String email, List<Book>? bookList}) : super(name: name, email: email) {
    if (bookList != null) this.bookList = bookList;
  }

  void addBook(Book book) {
    bookList.add(book);
  }

  void printInformation() {
    print("Customer info: name: $name, Email: $email");
    print("The books are: ");
    for (Book book in bookList) {
      print("Book: ${book.name}, ISBN: ${book.iSBN}, Edition: ${book.editionNumber}.");
      print("Author: ${book.author?.name}, ID: ${book.author?.id}, Email: ${book.author?.email}.");
    }
  }
  
}