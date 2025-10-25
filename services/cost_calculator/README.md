Shishkarev Andrey Maksimovich

Сборка Docker образа
docker build -t vm .

Отчеты в консоли:
1. Режим по умолчанию (выводятся все отчеты с заданными параметрами)
docker run --rm vm

2. Автоматический режим с кастомными параметрами
docker run --rm -e REPORT_COUNT=5 vm
docker run --rm -e HDD_TYPE=ssd vm
docker run --rm -e REPORT_COUNT=8 -e HDD_TYPE=sata vm

3. Интерактивный режим
docker run -it --rm -e REPORT_COUNT= vm

Запуск HTTP сервера

Запуск в фоновом режиме
docker run -d -p 1234:1234 vm ruby web_server.rb

Проверить что сервер запущен
curl http://localhost:1234/

Использование API

Расчет стоимости ВМ:
1. Базовая конфигурация
curl -G "http://localhost:1234/calculate" \
  --data-urlencode "cpu=4" \
  --data-urlencode "ram=8" \
  --data-urlencode "hdd_type=ssd" \
  --data-urlencode "hdd_capacity=500"

2. С дополнительными дисками
curl -G "http://localhost:1234/calculate" \
  --data-urlencode "cpu=4" \
  --data-urlencode "ram=8" \
  --data-urlencode "hdd_type=ssd" \
  --data-urlencode "hdd_capacity=500" \
  --data-urlencode 'volumes=[{"hdd_type":"sata","hdd_capacity":1000}]'

3. С несколькими дополнительными дисками
curl -G "http://localhost:1234/calculate" \
  --data-urlencode "cpu=4" \
  --data-urlencode "ram=16" \
  --data-urlencode "hdd_type=sas" \
  --data-urlencode "hdd_capacity=1000" \
  --data-urlencode 'volumes=[{"hdd_type":"sata","hdd_capacity":2000},{"hdd_type":"ssd","hdd_capacity":500}]'

Получение текущих цен
curl http://localhost:1234/prices