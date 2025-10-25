require_relative 'base_report'

class VMsWithMostVolumesReport < BaseReport
  def generate(n, options = {})
    validate_positive_integer(n, 'n')
    hdd_type = validate_hdd_type(options[:hdd_type])
    
    sorted_vms = @vms.sort_by { |vm| -vm.volumes_count_by_type(hdd_type) }
    top_vms = take_first_n(sorted_vms, n)
    
    type_suffix = hdd_type ? " (#{hdd_type.upcase})" : ""
    print_header("ТОП-#{n} ВМ С НАИБОЛЬШИМ КОЛИЧЕСТВОМ ДИСКОВ#{type_suffix}")
    
    top_vms.each_with_index do |vm, index|
      volumes_count = vm.volumes_count_by_type(hdd_type)
      print_vm_row(index, vm, "Количество дисков: #{volumes_count}")
    end
  end
end