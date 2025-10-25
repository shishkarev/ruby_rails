require 'sinatra'
require 'json'
require_relative 'vm_report_system'

# Настройки Sinatra
set :port, 1234
set :bind, '0.0.0.0'

# Вспомогательный метод для расчета стоимости
def calculate_vm_cost(params)
  # Получаем цены из загрузчика
  system = VMReportSystem.new
  prices = system.prices
  
  # Расчет стоимости основной конфигурации
  cpu_cost = params['cpu'].to_i * (prices['cpu'] || 0)
  ram_cost = params['ram'].to_i * (prices['ram'] || 0)
  hdd_cost = params['hdd_capacity'].to_i * (prices[params['hdd_type']] || 0)
  
  base_cost = cpu_cost + ram_cost + hdd_cost
  
  # Расчет стоимости дополнительных дисков
  volumes_cost = 0
  if params['volumes']
    volumes = JSON.parse(params['volumes']) rescue []
    volumes.each do |volume|
      volume_cost = volume['hdd_capacity'].to_i * (prices[volume['hdd_type']] || 0)
      volumes_cost += volume_cost
    end
  end
  
  total_cost = base_cost + volumes_cost
  
  {
    cost: total_cost,
    cost_rubles: (total_cost / 100.0).round(2),
    base_cost: base_cost,
    volumes_cost: volumes_cost,
    components: {
      cpu: cpu_cost,
      ram: ram_cost,
      hdd: hdd_cost
    }
  }
end

# Корневой маршрут с информацией
get '/' do
  content_type :json
  {
    service: 'VM Cost Calculator',
    version: '1.0',
    endpoints: {
      calculate: '/calculate?cpu=...&ram=...&hdd_type=...&hdd_capacity=...&volumes=...',
      prices: '/prices'
    }
  }.to_json
end

# Маршрут для расчета стоимости
get '/calculate' do
  content_type :json
  
  # Проверка обязательных параметров
  required_params = ['cpu', 'ram', 'hdd_type', 'hdd_capacity']
  missing_params = required_params.select { |param| params[param].to_s.empty? }
  
  unless missing_params.empty?
    status 400
    return { error: "Missing required parameters: #{missing_params.join(', ')}" }.to_json
  end
  
  # Валидация числовых параметров
  begin
    cpu = Integer(params['cpu'])
    ram = Integer(params['ram'])
    hdd_capacity = Integer(params['hdd_capacity'])
    
    if cpu <= 0 || ram <= 0 || hdd_capacity <= 0
      raise ArgumentError, "Parameters must be positive"
    end
  rescue ArgumentError
    status 400
    return { error: "Parameters cpu, ram, hdd_capacity must be positive integers" }.to_json
  end
  
  # Валидация типа диска
  valid_hdd_types = ['sata', 'ssd', 'sas']
  unless valid_hdd_types.include?(params['hdd_type'])
    status 400
    return { error: "Invalid hdd_type. Must be one of: #{valid_hdd_types.join(', ')}" }.to_json
  end
  
  # Расчет стоимости
  begin
    result = calculate_vm_cost(params)
    
    {
      vm_configuration: {
        cpu: params['cpu'].to_i,
        ram: params['ram'].to_i,
        hdd_type: params['hdd_type'],
        hdd_capacity: params['hdd_capacity'].to_i,
        volumes: params['volumes'] ? JSON.parse(params['volumes']) : []
      },
      cost_kopecks: result[:cost],
      cost_rubles: result[:cost_rubles],
      cost_breakdown: {
        base_configuration: result[:base_cost],
        additional_volumes: result[:volumes_cost],
        components: result[:components]
      }
    }.to_json
    
  rescue => e
    status 500
    { error: "Calculation error: #{e.message}" }.to_json
  end
end

# Маршрут для получения текущих цен
get '/prices' do
  content_type :json
  
  system = VMReportSystem.new
  prices = system.prices
  
  {
    prices: prices.transform_values { |v| v / 100.0 }, # Конвертируем в рубли
    last_updated: File.mtime('prices.csv').iso8601
  }.to_json
end

# Обработка ошибок
not_found do
  content_type :json
  { error: "Endpoint not found. Available endpoints: /calculate, /prices" }.to_json
end

error do
  content_type :json
  { error: "Internal server error: #{env['sinatra.error'].message}" }.to_json
end