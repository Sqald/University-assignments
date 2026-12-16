class CreateRegionsMembers < ActiveRecord::Migration[7.0]
  def change
    create_table :regions_members do |t|
      t.references :member, null:false
      t.references :region, null:false

      t.timestamps
    end
  end
end
