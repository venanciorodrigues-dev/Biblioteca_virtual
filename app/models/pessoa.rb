class Pessoa < ApplicationRecord
  has_many :emprestimos, dependent: :destroy
end
