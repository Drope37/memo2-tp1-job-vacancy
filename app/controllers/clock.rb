JobVacancy::App.controllers :clock do
  before do
    halt 404 if Padrino.env == :production && ENV['ENABLE_DATE_CONTROL'] != 'true'
  end

  post :set_date, map: '/date', csrf_protection: false do
    ClockRepository.new.set(Date.parse(params[:date]))
    status 200
  end

  post :reset_date, map: '/date/reset', csrf_protection: false do
    ClockRepository.new.delete_all
    status 200
  end
end
