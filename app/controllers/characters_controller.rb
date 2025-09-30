class CharactersController < ApplicationController
  # GET /characters or /characters.json
  def index
    @characters = Character.all
  end

  # GET /races/1 or /races/1.json
  def show
    @character = Character.find(params.expect(:id))
  end

  def edit
    @character = Character.find(params.expect(:id))
    @races = Race.all
  end

  def new
    @character = Character.new
    @races = Race.all
  end

  # POST /characters or /characters.json
  def create
    @character = Character.new(character_params)

    respond_to do |format|
      if @character.save
        format.html { redirect_to @character, notice: "Character was successfully created." }
        format.json { render :show, status: :created, location: @character }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @character.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /characters/1 or /races/1.json
  def update
    @character = Character.find(params.expect(:id))
    respond_to do |format|
      if @character.update(character_params)
        format.html { redirect_to @character, notice: "Character was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @character }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @character.errors, status: :unprocessable_entity }
      end
    end
  end


  private
    def character_params
      params.require(:character).permit(:name, :race_id)
    end
end
