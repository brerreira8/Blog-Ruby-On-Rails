require 'json'

class Book 
  FILE_PATH = "data/books.json"
  attr_accessor :title, :author, :rating, :description

  def initialize(title, rating, author, description)
    @title = title
    @author = author
    @rating = rating
    @description = description
  end

  def to_hash
    {
      title: @title,
      author: @author,
      rating: @rating,
      description: @description
    }
  end

  def self.ensure_file_exists
    unless File.exist?(FILE_PATH)
      File.write(FILE_PATH, JSON.pretty_generate([]))
    end
  end

  def self.all
    ensure_file_exists

    file_content = File.read(FILE_PATH)
    books_array = JSON.parse(file_content)

    books_array.map do |book_data|
      Book.new(
        book_data["title"],
        book_data["author"],
        book_data["rating"],
        book_data["description"]
      )
    end
  end

  def after_save
    self.class.ensure_file_exists

    books = self.class.all
    books << self

    books_as_hashes = books.map(&:to_hash)
    File.write(FILE_PATH, JSON.pretty_generate(books_as_hashes))
    
  end

end