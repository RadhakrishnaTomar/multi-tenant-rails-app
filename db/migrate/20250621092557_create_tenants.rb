class CreateTenants < ActiveRecord::Migration[8.0]
  def change
    create_table :tenants do |t|
      t.string :name
      t.string :slug
      t.string :db_name

      t.timestamps
    end
  end
end
