class CreateReports < ActiveRecord::Migration[7.0]
  def change
    create_table :reports do |t|
      t.text :content, null: false
      t.references :reservation, null: false

      t.timestamps
    end
  end
end
