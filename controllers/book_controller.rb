require_relative "../models/book"
require_relative "../views/book_view"

class BookController
  def initialize 
    @view = BookView.new
  end

  def create 
    title = @view.ask("Título do livro: ")
    author = @view.ask("Autor do livro: ")
    rating = @view.ask("Nota que você deu ao livro: ")
    description = @view.ask("Descrição breve: ")

    book = Book.new(title, author, rating, description)
    book.after_save

    @view.show_message("Livro salvo com sucesso, acesse nosso catálogo !.")
  end

  def list 
    books = Book.all
    @view.display_books(books)
  end

end