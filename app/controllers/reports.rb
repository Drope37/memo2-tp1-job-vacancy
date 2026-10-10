JobVacancy::App.controllers :reports do
  get :billing, map: '/reports/billing' do
    content_type 'application/json'
    build_job_board.billing_report.map { |entry| billing_report_entry_json(entry) }.to_json
  end
end
