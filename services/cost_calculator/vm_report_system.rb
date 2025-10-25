require_relative 'services/data_loader'
require_relative 'ui/user_interface'

class VMReportSystem
  attr_reader :vms, :prices, :data_loader

  def initialize
    @vms = []
    @prices = {}
    @data_loader = DataLoader.new
    load_data  # Загружаем данные сразу при инициализации!
  end

  def run
    begin
      if @vms.empty?
        puts "Ошибка: не загружены данные о виртуальных машинах"
        return
      end
      
      if @prices.empty?
        puts "Предупреждение: не загружены данные о ценах. Расчет стоимости будет невозможен."
      end
      
      start_ui
    rescue StandardError => e
      puts "Критическая ошибка при запуске системы: #{e.message}"
      puts "Трассировка:" if ENV['DEBUG']
      puts e.backtrace if ENV['DEBUG']
    end
  end

  private

  def load_data
    data = @data_loader.load_data
    @vms = data[:vms]
    @prices = data[:prices]
    puts "Данные загружены в VMReportSystem: #{@vms.size} ВМ, #{@prices.size} типов цен" if ENV['DEBUG']
  end

  def start_ui
    ui = UserInterface.new(@vms, @prices)
    ui.run
  end
end