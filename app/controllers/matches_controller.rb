class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    @match = Match.new(match_params)
    @players = Player.all
    if @match.save
      redirect_to matches_path, notice: "Match recorded successfully"
    else
      flash.now[:alert] = @match.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
