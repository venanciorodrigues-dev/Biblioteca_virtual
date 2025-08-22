class LivrosController < ApplicationController
  before_action :set_livro, only: [:show, :edit, :update, :destroy]

  # Lista todos os livros
  def index
    @livros = Livro.all.order(:titulo)
  end

  # Página de detalhes do livro
  def show
    # @livro já vem do before_action
  end

  # Formulário de criação
  def new
    @livro = Livro.new
  end

  # Cria um novo livro
  def create
    @livro = Livro.new(livro_params)
    if @livro.save
      redirect_to @livro, notice: "Livro criado com sucesso." # Vai para show
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Formulário de edição
  def edit
  end

  # Atualiza o livro
  def update
    if @livro.update(livro_params)
      redirect_to @livro, notice: "Livro atualizado com sucesso." # Vai para show
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Exclui o livro
  def destroy
    @livro.destroy
    redirect_to livros_path, notice: "Livro excluído com sucesso."
  end

  private

  # Busca o livro pelo id
  def set_livro
    @livro = Livro.find(params[:id])
  end

  # Parâmetros permitidos
  def livro_params
    params.require(:livro).permit(:titulo, :autor, :status)
  end
end
