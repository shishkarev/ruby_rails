require 'csv'
require_relative '../models/virtual_machine'
require_relative '../models/volume'

class DataLoader
  def initialize
    @vms = {}
    @prices = {}
    @volumes = []
  end

  def load_data(vms_file: 'vms.csv', volumes_file: 'volumes.csv', prices_file: 'prices.csv')
    puts "Загрузка данных из файлов..."
    puts "  #{vms_file}"
    puts "  #{volumes_file}" 
    puts "  #{prices_file}"
    
    load_vms(vms_file)
    load_prices(prices_file)
    load_volumes(volumes_file)
    associate_volumes_with_vms
    
    puts "Загрузка завершена:"
    puts "  Виртуальные машины: #{@vms.size}"
    puts "  Дополнительные диски: #{@volumes.size}"
    puts "  Типы цен: #{@prices.keys.join(', ')}"
    
    { vms: @vms.values, prices: @prices }
  end

  private

  def load_vms(file_path)
    puts "Загрузка ВМ из #{file_path}..."
    if File.exist?(file_path)
      # У файла vms.csv нет заголовков, используем индексы
      CSV.foreach(file_path, headers: false) do |row|
        vm = VirtualMachine.new(
          id: row[0].to_s,
          cpu: row[1].to_i,
          ram: row[2].to_i,
          hdd_type: row[3].to_s,
          hdd_capacity: row[4].to_i
        )
        @vms[vm.id] = vm
      end
      puts "  Загружено ВМ: #{@vms.size}"
    else
      puts "  Ошибка: файл #{file_path} не найден"
    end
  end

  def load_prices(file_path)
    puts "Загрузка цен из #{file_path}..."
    if File.exist?(file_path)
      # У файла prices.csv нет заголовков, используем индексы
      CSV.foreach(file_path, headers: false) do |row|
        type = row[0].to_s
        price = row[1].to_i
        if type && price
          @prices[type] = price
        end
      end
      puts "  Загружено типов цен: #{@prices.size}"
      puts "  Цены: #{@prices.inspect}"
    else
      puts "  Ошибка: файл #{file_path} не найден"
    end
  end

  def load_volumes(file_path)
    puts "Загрузка дополнительных дисков из #{file_path}..."
    if File.exist?(file_path)
      # У файла volumes.csv нет заголовков, используем индексы
      CSV.foreach(file_path, headers: false) do |row|
        volume = Volume.new(
          vm_id: row[0].to_s,
          hdd_type: row[1].to_s,
          hdd_capacity: row[2].to_i
        )
        @volumes << volume
      end
      puts "  Загружено дополнительных дисков: #{@volumes.size}"
    else
      puts "  Ошибка: файл #{file_path} не найден"
    end
  end

  def associate_volumes_with_vms
    puts "Связывание дисков с ВМ..."
    associated_count = 0
    @volumes.each do |volume|
      vm = @vms[volume.vm_id]
      if vm
        vm.add_volume(volume)
        associated_count += 1
      else
        puts "  Предупреждение: ВМ с ID #{volume.vm_id} не найдена"
      end
    end
    puts "  Связано дисков: #{associated_count}"
    
    # Выведем статистику по ВМ с дисками
    vms_with_volumes = @vms.values.count { |vm| vm.volumes.any? }
    puts "  ВМ с дополнительными дисками: #{vms_with_volumes}"
  end
end