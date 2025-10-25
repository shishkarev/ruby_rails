FROM ruby:3.2-alpine

WORKDIR /app

# Устанавливаем зависимости
RUN apk add --no-cache build-base

# Копируем Gemfile и устанавливаем гемы
COPY Gemfile .
RUN bundle install

# Копируем остальные файлы
COPY . .

# Открываем порт для HTTP сервера
EXPOSE 1234

# Переменные окружения для отчетов (из ДЗ3)
ENV REPORT_COUNT=10
ENV HDD_TYPE=

# Настройка вывода:
# REPORT_COUNT=10 (1-200)
# HDD_TYPE=ssd ("" - все виды дисков, ssd, sata, sas)

# Запуск по умолчанию - интерактивный режим отчетов
CMD ["ruby", "main.rb"]