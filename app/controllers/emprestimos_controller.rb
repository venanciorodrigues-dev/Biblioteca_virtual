class EmprestimosController < ApplicationController
  before_action :set_emprestimo, only: [:show, :edit, :update, :destroy]

  # GET /emprestimos
  def index
    @emprestimos = Emprestimo.all
  end

  # GET /emprestimos/:id
  def show
  end

  # GET /emprestimos/new
  def new
    @emprestimo = Emprestimo.new
  end

  # POST /emprestimos
  def create
    livro = Livro.find_or_create_by(titulo: params[:emprestimo][:livro])
    usuario = Pessoa.find_or_create_by(nome: params[:emprestimo][:usuario])

    @emprestimo = Emprestimo.new(
      livro: livro,
      pessoa: usuario,
      data_inicio: params[:emprestimo][:data_inicio],
      data_devolucao: params[:emprestimo][:data_devolucao]
    )

    if @emprestimo.save
      redirect_to emprestimos_path, notice: "Empréstimo criado com sucesso."
    else
      render :new
    end
  end

  # GET /emprestimos/:id/edit
  def edit
  end

  # PATCH/PUT /emprestimos/:id
  def update
    livro = Livro.find_or_create_by(titulo: params[:emprestimo][:livro])
    usuario = Pessoa.find_or_create_by(nome: params[:emprestimo][:usuario])

    if @emprestimo.update(
      livro: livro,
      pessoa: usuario,
      data_inicio: params[:emprestimo][:data_inicio],
      data_devolucao: params[:emprestimo][:data_devolucao]
    )
      redirect_to emprestimos_path, notice: "Empréstimo atualizado com sucesso."
    else
      render :edit
    end
  end

  # DELETE /emprestimos/:id
  def destroy
    if @emprestimo
      @emprestimo.destroy
      redirect_to emprestimos_path, notice: "Empréstimo removido com sucesso."
    else
      redirect_to emprestimos_path, alert: "Empréstimo não encontrado."
    end
  end

  private

  # Callback para setar o empréstimo antes de show, edit, update e destroy
  def set_emprestimo
    @emprestimo = Emprestimo.find_by(id: params[:id])
    unless @emprestimo
      flash[:alert] = "Empréstimo não encontrado."
      redirect_to emprestimos_path
    end
  end
end
