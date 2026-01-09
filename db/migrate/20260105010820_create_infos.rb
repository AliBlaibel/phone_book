class CreateInfos < ActiveRecord::Migration[8.1]
  def change
    create_table :infos do |t|
      t.string :email
      t.string :phone_number
      t.references :contact, null: false, foreign_key: true

      t.timestamps
    end
  end
end
