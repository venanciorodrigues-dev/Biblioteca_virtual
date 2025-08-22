class CreateLivros < ActiveRecord::Migration[8.0]
  def change
    create_table :livros do |t|
      t.string :titulo
      t.string :autor
      t.string :status

      t.timestamps
    end
  end
end
