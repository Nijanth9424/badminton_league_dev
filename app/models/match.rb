class Match < ApplicationRecord
    belongs_to :winner,
             class_name: "Player",
             counter_cache: :wins_count

    belongs_to :loser,
             class_name: "Player",
             counter_cache: :losses_count

    validate :winner_and_loser_cannot_be_same

    private

    def winner_and_loser_cannot_be_same
        errors.add(:base, "Winner and loser must be different") if winner_id == loser_id
    end
end
