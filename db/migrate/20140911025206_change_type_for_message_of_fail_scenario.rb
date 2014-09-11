class ChangeTypeForMessageOfFailScenario < ActiveRecord::Migration
  def change
    change_column :fail_scenarios, :error_trace, :binary, :limit => 10.megabyte
  end
end
