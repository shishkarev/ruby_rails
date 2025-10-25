class CostCalculator
    def self.calculate_vm_cost(vm, prices)
      vm.total_cost(prices)
    end
  
    def self.sort_vms_by_cost(vms, prices, ascending: false)
      vms.sort_by { |vm| calculate_vm_cost(vm, prices) }.tap do |sorted|
        sorted.reverse! unless ascending
      end
    end
  end