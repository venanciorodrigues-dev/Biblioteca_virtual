class AddDataInicioAndDataPrevistaToEmprestimos < ActiveRecord::Migration[8.0]
  def change
    add_column :emprestimos, :data_inicio, :date
    add_column :emprestimos, :data_prevista, :date
  end
end
