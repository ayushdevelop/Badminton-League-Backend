class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player"
  belongs_to :loser, class_name: "Player"

  validate :player_should_be_unique

  private

  def player_should_be_unique
    if winner_id == loser_id
      errors.add(:base, "Winner and loser must be different players")
    end
  end
end
