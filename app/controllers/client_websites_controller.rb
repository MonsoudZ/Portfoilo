class ClientWebsitesController < ApplicationController
  before_action :set_client_website, only: %i[ show edit update destroy ]

  # GET /client_websites or /client_websites.json
  def index
    @client_websites = ClientWebsite.all
  end

  # GET /client_websites/1 or /client_websites/1.json
  def show
  end

  # GET /client_websites/new
  def new
    @client_website = ClientWebsite.new
  end

  # GET /client_websites/1/edit
  def edit
  end

  # POST /client_websites or /client_websites.json
  def create
    @client_website = ClientWebsite.new(client_website_params)

    respond_to do |format|
      if @client_website.save
        format.html { redirect_to @client_website, notice: "Client website was successfully created." }
        format.json { render :show, status: :created, location: @client_website }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @client_website.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /client_websites/1 or /client_websites/1.json
  def update
    respond_to do |format|
      if @client_website.update(client_website_params)
        format.html { redirect_to @client_website, notice: "Client website was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @client_website }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @client_website.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /client_websites/1 or /client_websites/1.json
  def destroy
    @client_website.destroy!

    respond_to do |format|
      format.html { redirect_to client_websites_path, notice: "Client website was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_client_website
      @client_website = ClientWebsite.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def client_website_params
      params.expect(client_website: [ :client_name, :project_name, :description, :technologies, :live_url, :image_url, :featured, :completed_at ])
    end
end
