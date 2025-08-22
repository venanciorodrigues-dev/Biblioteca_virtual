class Emprestimo < ApplicationRecord
  belongs_to :livro
  belongs_to :pessoa

  # Escopo para pegar apenas empréstimos que ainda não foram devolvidos
  scope :abertos, -> { where(data_devolucao: nil) }
end
