class CreatePlayers < ActiveRecord::Migration[8.1]
  def change
    create_table :players do |t|
      t.string :name
      t.string :position
      t.integer :salary
      t.string :team
      t.float :projected_points

      t.timestamps
    end
  end
end
