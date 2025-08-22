class PessoasController < ApplicationController
  before_action :set_pessoa, only: [:show, :edit, :update, :destroy]

  # GET /pessoas
  def index
    @pessoas = Pessoa.all
  end

  # GET /pessoas/:id
  def show
  end

  # GET /pessoas/new
  def new
    @pessoa = Pessoa.new
  end

  # POST /pessoas
  def create
    @pessoa = Pessoa.new(pessoa_params)
    if @pessoa.save
      redirect_to pessoas_path, notice: "Pessoa criada com sucesso."
    else
      render :new
    end
  end

  # GET /pessoas/:id/edit
  def edit
  end

  # PATCH/PUT /pessoas/:id
  def update
    if @pessoa.update(pessoa_params)
      redirect_to pessoas_path, notice: "Pessoa atualizada com sucesso."
    else
      render :edit
    end
  end

  # DELETE /pessoas/:id
  def destroy
    if @pessoa
      @pessoa.destroy
      redirect_to pessoas_path, notice: "Pessoa excluída com sucesso."
    else
      redirect_to pessoas_path, alert: "Pessoa não encontrada."
    end
  end

  private

  # Callback para setar a pessoa antes de show, edit, update e destroy
  def set_pessoa
    @pessoa = Pessoa.find_by(id: params[:id])
    unless @pessoa
      flash[:alert] = "Pessoa não encontrada."
      redirect_to pessoas_path
    end
  end

  # Somente os parâmetros permitidos
  def pessoa_params
    params.require(:pessoa).permit(:nome, :email, :telefone)
  end
end
