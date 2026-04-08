class UsersController < ApplicationController

  # ❌ SQL Injection
  def search
    name = params[:name]
    @users = User.where("name = '#{name}'")  # dangereux
    render json: @users
  end

  # ❌ Command Injection
  def run_command
    cmd = params[:cmd]
    output = `#{cmd}`   # backticks = execution shell
    render plain: output
  end

  # ❌ XSS (Cross-Site Scripting)
  def greet
    name = params[:name]
    render html: "Hello #{name}".html_safe  # html_safe = très dangereux
  end

  # ❌ Mass Assignment
  def create
    user = User.new(params[:user])  # pas de strong params
    user.save
    render json: user
  end

  # ❌ Open Redirect
  def redirect_user
    redirect_to params[:url]  # redirection non sécurisée
  end

  # ❌ File Disclosure
  def download
    file = params[:file]
    send_file "/var/www/files/#{file}"  # path traversal possible
  end

end
