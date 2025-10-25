require_relative 'vm_report_system'

def run_all_reports
  # Создаем систему
  system = VMReportSystem.new
  
  n = ENV['REPORT_COUNT'] ? ENV['REPORT_COUNT'].to_i : 10
  hdd_type = ENV['HDD_TYPE'].to_s.empty? ? nil : ENV['HDD_TYPE']
  
  if system.vms.empty?
    puts "ОШИБКА: Не загружены виртуальные машины!"
    return
  end
  
  reports = [
    MostExpensiveVMsReport,
    CheapestVMsReport,
    MostVoluminousVMsReport,
    VMsWithMostVolumesReport,
    VMsWithLargestVolumesReport
  ]
  
  reports.each do |report_class|
    report = report_class.new(system.vms, system.prices)
    options = hdd_type ? { hdd_type: hdd_type } : {}
    report.generate(n, options)
    puts  # Пустая строка между отчетами
  end
end

def main
  # Проверяем, заданы ли переменные окружения для отчетов
  report_count_set = !ENV['REPORT_COUNT'].to_s.empty?
  hdd_type_set = !ENV['HDD_TYPE'].to_s.empty?
  
  # Если задана хотя бы одна переменная - запускаем все отчеты
  if report_count_set || hdd_type_set
    run_all_reports
  else
    # Иначе запускаем интерактивный режим
    system = VMReportSystem.new
    system.run
  end
rescue StandardError => e
  puts "Ошибка: #{e.message}"
  exit 1
end

main if __FILE__ == $0