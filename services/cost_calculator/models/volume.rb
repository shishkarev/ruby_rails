class Volume
  attr_reader :vm_id, :hdd_type, :hdd_capacity

  def initialize(vm_id:, hdd_type:, hdd_capacity:)
    @vm_id = vm_id.to_s  # Гарантируем, что vm_id - строка
    @hdd_type = hdd_type.to_s
    @hdd_capacity = hdd_capacity.to_i
  end
end