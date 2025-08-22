class Livro < ApplicationRecord
  has_many :emprestimos, dependent: :restrict_with_error
  
end
