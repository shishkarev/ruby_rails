module Validatable
    def validate_positive_integer(value, field_name)
      return value if value.is_a?(Integer) && value > 0
      
      raise ArgumentError, "#{field_name} должен быть положительным целым числом"
    end
  
    def validate_hdd_type(hdd_type, valid_types = ['sata', 'ssd', 'sas'])
      return nil if hdd_type.nil? || hdd_type.empty?
      return hdd_type if valid_types.include?(hdd_type.downcase)
      
      raise ArgumentError, "Неверный тип диска: #{hdd_type}. Допустимые значения: #{valid_types.join(', ')}"
    end
  
    def validate_n_value(n, max_possible)
      validate_positive_integer(n, 'n')
      
      if n > max_possible
        puts "Предупреждение: запрошено #{n} элементов, но доступно только #{max_possible}. Будут показаны все доступные."
        max_possible
      else
        n
      end
    end
  end