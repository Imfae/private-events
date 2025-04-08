class AddTitleDescriptionToEvent < ActiveRecord::Migration[7.2]
  def change
    add_column :events, :title, :string
    add_column :events, :description, :text
  end
end
