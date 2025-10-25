require_relative 'base_report'

class VMsWithLargestVolumesReport < BaseReport
  def generate(n, options = {})
    validate_positive_integer(n, 'n')
    hdd_type = validate_hdd_type(options[:hdd_type])
    
    sorted_vms = @vms.sort_by { |vm| -vm.volumes_capacity_by_type(hdd_type) }
    top_vms = take_first_n(sorted_vms, n)
    
    type_suffix = hdd_type ? " (#{hdd_type.upcase})" : ""
    print_header("ТОП-#{n} ВМ С НАИБОЛЬШИМ ОБЪЕМОМ ДОПОЛНИТЕЛЬНЫХ ДИСКОВ#{type_suffix}")
    
    top_vms.each_with_index do |vm, index|
      volumes_capacity = vm.volumes_capacity_by_type(hdd_type)
      print_vm_row(index, vm, "Объем доп. дисков: #{format_volume(volumes_capacity)}")
    end
  end
end