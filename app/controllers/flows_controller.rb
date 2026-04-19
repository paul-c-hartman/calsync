# typed: false

class FlowsController < ApplicationController
  before_action :set_user
  before_action :set_flow, only: %i[ show edit update destroy ]

  # GET /flows or /flows.json
  def index
    @flows = @user.flows.includes(:source, :destination)
  end

  # GET /flows/1 or /flows/1.json
  def show
  end

  # GET /flows/new
  def new
    @flow = @user.flows.new
  end

  # GET /flows/1/edit
  def edit
  end

  # POST /flows or /flows.json
  def create
    @flow = @user.flows.new(flow_params)

    respond_to do |format|
      if @flow.save
        format.html { redirect_to [ @user, @flow ], notice: "Flow was successfully created." }
        format.json { render :show, status: :created, location: user_flow_url(@user, @flow) }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @flow.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /flows/1 or /flows/1.json
  def update
    respond_to do |format|
      if @flow.update(flow_params)
        format.html { redirect_to [ @user, @flow ], notice: "Flow was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: user_flow_url(@user, @flow) }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @flow.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /flows/1 or /flows/1.json
  def destroy
    @flow.destroy!

    respond_to do |format|
      format.html { redirect_to user_flows_path(@user), notice: "Flow was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:user_id))
    end

    def set_flow
      @flow = @user.flows.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def flow_params
      params.expect(flow: [ :source_calendar_id, :destination_calendar_id, :label ])
    end
end
