class VirtualMachine
  attr_reader :id, :cpu, :ram, :hdd_type, :hdd_capacity, :volumes

  def initialize(id:, cpu:, ram:, hdd_type:, hdd_capacity:)
    @id = id.to_s  # Гарантируем, что ID - строка
    @cpu = cpu.to_i
    @ram = ram.to_i
    @hdd_type = hdd_type.to_s
    @hdd_capacity = hdd_capacity.to_i
    @volumes = []
  end

  def add_volume(volume)
    @volumes << volume
  end

  def total_cost(prices)
    return 0 if prices.nil? || prices.empty?
    
    base_cost = calculate_base_cost(prices)
    volumes_cost = calculate_volumes_cost(prices)
    base_cost + volumes_cost
  end

  def total_volume_by_type(hdd_type = nil)
    base_volume = (hdd_type.nil? || @hdd_type == hdd_type) ? @hdd_capacity : 0
    additional_volumes = @volumes.sum do |volume|
      (hdd_type.nil? || volume.hdd_type == hdd_type) ? volume.hdd_capacity : 0
    end
    base_volume + additional_volumes
  end

  def volumes_count_by_type(hdd_type = nil)
    @volumes.count { |volume| hdd_type.nil? || volume.hdd_type == hdd_type }
  end

  def volumes_capacity_by_type(hdd_type = nil)
    @volumes.sum { |volume| (hdd_type.nil? || volume.hdd_type == hdd_type) ? volume.hdd_capacity : 0 }
  end

  private

  def calculate_base_cost(prices)
    cpu_cost = @cpu * (prices['cpu'] || 0)
    ram_cost = @ram * (prices['ram'] || 0)
    hdd_cost = @hdd_capacity * (prices[@hdd_type] || 0)
    cpu_cost + ram_cost + hdd_cost
  end

  def calculate_volumes_cost(prices)
    @volumes.sum { |volume| volume.hdd_capacity * (prices[volume.hdd_type] || 0) }
  end
end