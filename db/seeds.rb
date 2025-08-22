# criando livros e pessoas
livro1 = Livro.create!(titulo: "Ruby para Iniciantes", categoria: "Programação", estoque: 5, preco_dia: 10)
pessoa1 = Pessoa.create!(nome: "Venâncio", idade: 25)

# criando empréstimo
Emprestimo.create!(livro: livro1, pessoa: pessoa1)
