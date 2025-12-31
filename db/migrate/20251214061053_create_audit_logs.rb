class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs do |t|
      t.string  :entity_type, null: false
      t.bigint  :entity_id, null: false

      t.string  :action, null: false
      t.jsonb   :metadata, null: false, default: {}

      t.references :performed_by, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :audit_logs, [:entity_type, :entity_id]
    add_index :audit_logs, :action
  end
end
