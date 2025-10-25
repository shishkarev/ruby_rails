module ReportUtils
    def format_cost(cost_in_kopecks)
      rubles = cost_in_kopecks / 100.0
      format('%.2f руб.', rubles)
    end
  
    def format_volume(capacity_in_gb)
      if capacity_in_gb >= 1024
        terabytes = capacity_in_gb / 1024.0
        format('%.1f ТБ', terabytes)
      else
        "#{capacity_in_gb} ГБ"
      end
    end
  
    def print_header(title)
      puts "\n"
      puts title.center(60)
    end
  
    def print_vm_row(index, vm, additional_info = "")
      puts "#{(index + 1).to_s.rjust(3)}. VM #{vm.id.ljust(8)} #{additional_info}"
    end
  end