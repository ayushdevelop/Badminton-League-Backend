class LeaderboardsController < ApplicationController
  def index
    @leaderboard = Player.leaderboard
    render json: @leaderboard
  end
end
