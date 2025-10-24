class LoginsController < ApplicationController
    def show
    end
  
    def create
      if params[:password] == '1234'
        session[:login] = params[:login]
        
        session[:balance] = params[:balance].presence || 1000
        
        greeting = time_based_greeting
        redirect_to login_path, notice: "#{greeting}, #{params[:login]}"
      else
        redirect_to login_path, notice: 'Неверный пароль'
      end
    end
  
    def destroy
      session.delete(:login)
      session.delete(:balance)
      redirect_to login_path, notice: 'Вы вышли'
    end
  
    private
  
    def time_based_greeting
      current_hour = Time.now.hour
      
      case current_hour
      when 5..11
        "Доброе утро"
      when 12..17
        "Добрый день"
      when 18..22
        "Добрый вечер"
      else
        "Доброй ночи"
      end
    end
  end
  