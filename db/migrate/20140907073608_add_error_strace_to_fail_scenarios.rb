class AddErrorStraceToFailScenarios < ActiveRecord::Migration
  def change
    add_column :fail_scenarios, :error_trace, :text
  end
end
