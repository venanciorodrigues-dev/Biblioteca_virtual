json.extract! emprestimo, :id, :livro_id, :pessoa_id, :data_emprestimo, :data_devolucao, :created_at, :updated_at
json.url emprestimo_url(emprestimo, format: :json)
