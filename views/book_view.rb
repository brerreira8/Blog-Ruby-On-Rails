class BookView
  def ask(message)
    puts message
    gets.chomp
  end

  def show_message(message)
    puts message
  end

  def display_books(books)
    if books.empty?
      puts "Nenhum livro cadastrado até o momento."
    else
      books.each_with_index do |book, index|
        puts "Livro #{index + 1}"
        puts "Título: #{book.title}"
        puts "Autor: #{book.author}"
        puts "Nota: #{book.rating}"
        puts "Descrição #{book.description}"
        puts "-" * 30
      end
    end
  end

end