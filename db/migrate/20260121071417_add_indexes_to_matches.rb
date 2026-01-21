class AddIndexesToMatches < ActiveRecord::Migration[8.0]
  def change
    add_index :matches, :winner_id
    add_index :matches, :loser_id 

    add_column :players, :wins_count, :integer, default: 0, null: false
    add_column :players, :losses_count, :integer, default: 0, null: false
  end
end
