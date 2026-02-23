require_relative "controllers/book_controller"

controller = BookController.new

loop do 
  puts "1 - Adicionar livro"
  puts "2 - Listar livros"
  puts "3 - Sair"

  print "Escolha uma opção: "
  choice = gets.chomp

  case choice
  when "1"
    controller.create
  when "2"
    controller.list 
  when "3"
    puts "Encerrando..."
    break
  else
    puts "Opção inválida."  
  end
end
