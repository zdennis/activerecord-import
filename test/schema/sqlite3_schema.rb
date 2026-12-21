# frozen_string_literal: true

ActiveRecord::Schema.define do
  create_table :alarms, force: true do |t|
    t.column :device_id, :integer, null: false
    t.column :alarm_type, :integer, null: false
    t.column :status, :integer, null: false
    t.column :metadata, :text
    t.column :secret_key, :binary
    t.datetime :created_at
    t.datetime :updated_at
  end

  add_index :alarms, [:device_id, :alarm_type], unique: true, where: 'status <> 0'

  create_table :sections, primary_key: :order, force: :cascade do |t|
    t.string :name
  end

  execute "CREATE UNIQUE INDEX index_sections_on_lower_name ON sections (lower(name))"
end
