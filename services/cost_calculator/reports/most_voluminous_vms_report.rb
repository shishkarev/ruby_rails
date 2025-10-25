require_relative 'base_report'

class MostVoluminousVMsReport < BaseReport
  def generate(n, options = {})
    validate_positive_integer(n, 'n')
    hdd_type = validate_hdd_type(options[:hdd_type])
    
    sorted_vms = @vms.sort_by { |vm| -vm.total_volume_by_type(hdd_type) }
    top_vms = take_first_n(sorted_vms, n)
    
    type_suffix = hdd_type ? " (#{hdd_type.upcase})" : ""
    print_header("ТОП-#{n} САМЫХ ОБЪЕМНЫХ ВМ#{type_suffix}")
    
    top_vms.each_with_index do |vm, index|
      total_volume = vm.total_volume_by_type(hdd_type)
      print_vm_row(index, vm, "Общий объем: #{format_volume(total_volume)}")
    end
  end
end