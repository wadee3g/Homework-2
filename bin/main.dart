import 'exercise.dart';

void main() {
  Author author1 = Author("Mohammed ibrahim", "mohammedibrahim@test.com");
  Author author2 = Author("Faisal Khalid", "faisalkhalid@test.com");
  Author author3 = Author("Ahmed Rayan", "ahmedrayan@test.com");

  Book book1 = Book("Atomic Habits", "3764837", 9, author1);
  Book book2 = Book("Power of habits", "57577388", 14, author2);
  Book book3 = Book("Rich dad and poor dad", "3553208797", 3, author3);

  print("Author 1 ID: ${author1.id}");
  print("Author 2 ID: ${author2.id}");
  print("Author 3 ID: ${author3.id}");

  Customer customer1 = Customer(name: "Mohammed", email: "mohammed@test.com");

  customer1.addBook(book1);
  customer1.addBook(book2);
  customer1.addBook(book3);

  customer1.printInformation();
}