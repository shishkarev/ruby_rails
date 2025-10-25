require_relative '../reports/most_expensive_vms_report'
require_relative '../reports/cheapest_vms_report'
require_relative '../reports/most_voluminous_vms_report'
require_relative '../reports/vms_with_most_volumes_report'
require_relative '../reports/vms_with_largest_volumes_report'

class UserInterface
  def initialize(vms, prices)
    @vms = vms
    @prices = prices
  end

  def run
    loop do
      show_menu
      choice = get_user_choice
      
      case choice
      when 1 then generate_most_expensive_report
      when 2 then generate_cheapest_report
      when 3 then generate_most_voluminous_report
      when 4 then generate_most_volumes_report
      when 5 then generate_largest_volumes_report
      when 0 then break
      else puts "Неверный выбор. Попробуйте снова."
      end
    end
    
    puts "До свидания!"
  end

  private

  def show_menu
    puts "\nСИСТЕМА ОТЧЕТОВ ПО ВИРТУАЛЬНЫМ МАШИНАМ"
    puts "1. Самые дорогие ВМ"
    puts "2. Самые дешевые ВМ"
    puts "3. Самые объемные ВМ"
    puts "4. ВМ с наибольшим количеством дисков"
    puts "5. ВМ с наибольшим объемом дополнительных дисков"
    puts "0. Выход"
    print "Выберите отчет: "
  end

  def get_user_choice
    gets.chomp.to_i
  rescue StandardError
    -1
  end

  def get_n_value
    print "Введите количество ВМ для отображения: "
    gets.chomp.to_i
  end

  def get_hdd_type
    print "Введите тип диска (sata/ssd/sas) или нажмите Enter для всех типов: "
    input = gets.chomp.strip
    input.empty? ? nil : input
  end

  def generate_most_expensive_report
    n = get_n_value
    report = MostExpensiveVMsReport.new(@vms, @prices)
    report.generate(n)
  end

  def generate_cheapest_report
    n = get_n_value
    report = CheapestVMsReport.new(@vms, @prices)
    report.generate(n)
  end

  def generate_most_voluminous_report
    n = get_n_value
    hdd_type = get_hdd_type
    report = MostVoluminousVMsReport.new(@vms, @prices)
    report.generate(n, hdd_type: hdd_type)
  end

  def generate_most_volumes_report
    n = get_n_value
    hdd_type = get_hdd_type
    report = VMsWithMostVolumesReport.new(@vms, @prices)
    report.generate(n, hdd_type: hdd_type)
  end

  def generate_largest_volumes_report
    n = get_n_value
    hdd_type = get_hdd_type
    report = VMsWithLargestVolumesReport.new(@vms, @prices)
    report.generate(n, hdd_type: hdd_type)
  end
end