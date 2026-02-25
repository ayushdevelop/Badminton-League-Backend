class Player < ApplicationRecord
  has_many :won_matches,
           class_name: "Match",
           foreign_key: :winner_id,
           dependent: :destroy

  has_many :lost_matches,
           class_name: "Match",
           foreign_key: :loser_id,
           dependent: :destroy

  validates :name, presence: true, uniqueness: true

# Leaderboard logic
def self.leaderboard
  all.map do |player|
    {
      id: player.id,
      name: player.name,
      wins: player.won_matches.count,
      losses: player.lost_matches.count
    }
  end.sort_by { |p| -p[:wins] }
end
end
