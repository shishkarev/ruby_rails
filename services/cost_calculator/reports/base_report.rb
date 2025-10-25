require_relative '../modules/validatable'
require_relative '../modules/report_utils'

class BaseReport
  include Validatable
  include ReportUtils

  def initialize(vms, prices)
    @vms = vms
    @prices = prices
  end

  def generate(n, options = {})
    raise NotImplementedError, "Метод generate должен быть реализован в подклассе"
  end

  protected

  def take_first_n(vms, n)
    n = validate_n_value(n, vms.size)
    vms.take(n)
  end

  def print_vm_row(index, vm, additional_info = "")
    vm_id = vm.id.to_s  # Убедимся, что ID - строка
    puts "#{(index + 1).to_s.rjust(3)}. VM #{vm_id.ljust(8)} #{additional_info}"
  end
end