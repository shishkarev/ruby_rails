require_relative 'base_report'
require_relative '../services/cost_calculator'

class MostExpensiveVMsReport < BaseReport
  def generate(n, options = {})
    validate_positive_integer(n, 'n')
    
    sorted_vms = CostCalculator.sort_vms_by_cost(@vms, @prices, ascending: false)
    top_vms = take_first_n(sorted_vms, n)
    
    print_header("ТОП-#{n} САМЫХ ДОРОГИХ ВИРТУАЛЬНЫХ МАШИН")
    
    top_vms.each_with_index do |vm, index|
      cost = CostCalculator.calculate_vm_cost(vm, @prices)
      print_vm_row(index, vm, "Стоимость: #{format_cost(cost)}")
    end
  end
end