class GoatsController < ApplicationController
  before_action :set_goat, only: %i[ show edit update destroy ]

  # GET /goats or /goats.json
  def index
    @goats = Goat.all
  end

  # GET /bucks
  def bucks
    @goats = Goat.bucks
  end

  # GET /cohort/:cohort
  def cohort
    @cohort = params["cohort"]
    @goats = Goat.cohort(@cohort)
  end

  # GET /does_for_sale
  def does_for_sale
    @goats = Goat.does_for_sale
  end

  # GET /bucks_for_sale
  def bucks_for_sale
    @goats = Goat.bucks_for_sale
  end

  # GET /wethers_for_sale
  def wethers_for_sale
    @goats = Goat.wethers_for_sale
  end

  # GET /goats/1 or /goats/1.json
  def show
  end

  # GET /goats/new
  def new
    @goat = Goat.new
  end

  # GET /goats/1/edit
  def edit
  end

  # POST /goats or /goats.json
  def create
    puts goat_params
    @goat = Goat.new(goat_params)

    respond_to do |format|
      if @goat.save
        format.html { redirect_to @goat, notice: "Goat was successfully created." }
        format.json { render :show, status: :created, location: @goat }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @goat.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /goats/1 or /goats/1.json
  def update
    respond_to do |format|
      if @goat.update(goat_params)
        format.html { redirect_to @goat, notice: "Goat was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @goat }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @goat.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /goats/1 or /goats/1.json
  def destroy
    @goat.destroy!

    respond_to do |format|
      format.html { redirect_to goats_path, notice: "Goat was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_goat
      @goat = Goat.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def goat_params
      params.expect(goat: [ :name, :description, :sex, :sire_id, :dam_id, :cohort, :for_sale ])
    end
end
