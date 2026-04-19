# typed: false

class CalendarsController < ApplicationController
  before_action :set_user
  before_action :set_user_account, except: :index
  before_action :set_calendar, only: %i[ show edit update destroy ]

  # GET /calendars or /calendars.json
  def index
    @calendars = @user.calendars.includes(:user_account)
  end

  # GET /calendars/1 or /calendars/1.json
  def show
  end

  # GET /calendars/new
  def new
    @calendar = @user_account.calendars.new
  end

  # GET /calendars/1/edit
  def edit
  end

  # POST /calendars or /calendars.json
  def create
    @calendar = @user_account.calendars.new(calendar_params)

    respond_to do |format|
      if @calendar.save
        format.html { redirect_to user_calendars_path(@user), notice: "Calendar was successfully created." }
        format.json { render :show, status: :created, location: user_user_account_calendar_url(@user, @user_account, @calendar) }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @calendar.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /calendars/1 or /calendars/1.json
  def update
    respond_to do |format|
      if @calendar.update(calendar_params)
        format.html { redirect_to user_calendars_path(@user), notice: "Calendar was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: user_user_account_calendar_url(@user, @user_account, @calendar) }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @calendar.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /calendars/1 or /calendars/1.json
  def destroy
    @calendar.destroy!

    respond_to do |format|
      format.html { redirect_to user_calendars_path(@user), notice: "Calendar was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:user_id))
    end

    def set_user_account
      @user_account = @user.user_accounts.find(params.expect(:user_account_id))
    end

    def set_calendar
      @calendar = @user_account.calendars.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def calendar_params
      params.expect(calendar: [ :provider_id, :label, :feed_url, :sync_cursor, :last_synced_at ])
    end
end
