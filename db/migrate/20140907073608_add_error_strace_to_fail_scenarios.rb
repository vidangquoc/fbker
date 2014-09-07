class AddErrorStraceToFailScenarios < ActiveRecord::Migration
  def change
    add_column :fail_scenarios, :error_trace, :string
  end
end
