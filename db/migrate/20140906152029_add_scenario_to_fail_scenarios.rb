class AddScenarioToFailScenarios < ActiveRecord::Migration
  def change
    add_column :fail_scenarios, :scenario, :string
  end
end
