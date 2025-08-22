class CreateEmprestimos < ActiveRecord::Migration[8.0]
  def change
    create_table :emprestimos do |t|
      t.references :livro, null: false, foreign_key: true
      t.references :pessoa, null: false, foreign_key: true
      t.date :data_emprestimo
      t.date :data_devolucao

      t.timestamps
    end
  end
end
