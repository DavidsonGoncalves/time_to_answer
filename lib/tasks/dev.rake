

namespace :dev do

  DEV_ENV_ONLY = "Este comando só pode ser executado em ambiente de desenvolvimento"
  DEFAULT_PASSOWRD = '123456'

  desc "Setup development environment"
  task setup: :environment do

    if Rails.env.development?
      show_spinner("Apagando BD...") {%x(rails db:drop)}
      show_spinner("Criando BD...") {%x(rails db:create)}
      show_spinner("Migrando BD...") {%x(rails db:migrate)}
      Rake::Task["dev:add_default_admin"].invoke
      Rake::Task["dev:add_extra_admins"].invoke
      Rake::Task["dev:add_default_user"].invoke
    else
      puts DEV_ENV_ONLY
    end
  end

  desc "Add default admin user"
  task :add_default_admin, :environment do
    if Rails.env.development?
      show_spinner("Adicionando usuario administrador...") do
        Admin.create!(
          email: 'admin@test.com',
          password: DEFAULT_PASSOWRD,
          password_confirmation: DEFAULT_PASSOWRD
        )
      end
    else
      puts DEV_ENV_ONLY
    end
  end


  desc "Add extra admin users"
  task :add_extra_admins, :environment do
    if Rails.env.development?
      show_spinner("Adicionando usuario extra administrador...") do
        10.times do |i| 
        Admin.create!(
          email: Faker::Internet.email,
          password: DEFAULT_PASSOWRD,
          password_confirmation: DEFAULT_PASSOWRD
        )
        end
      end
    else
      puts DEV_ENV_ONLY
    end
  end

  desc "add default user"
  task :add_default_user, :environment do
    if Rails.env.development?
      show_spinner("Adicionando usuario padrão...") do
        User.create!(
          email: 'user@test.com',
          password: DEFAULT_PASSOWRD,
          password_confirmation: DEFAULT_PASSOWRD
        )
      end
    else
      puts DEV_ENV_ONLY
    end

  end

  private
 
  def show_spinner(msg_start, msg_end = "Concluído")
      spinner = TTY::Spinner.new("[:spinner] #{msg_start}")
      spinner.auto_spin
      yield
      spinner.success("(#{msg_end})")
 end
end
