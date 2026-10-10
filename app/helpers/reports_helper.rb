JobVacancy::App.helpers do
  def billing_report_entry_json(entry)
    { email: entry.email, plan: entry.plan_name, offers: entry.offers,
      active_offers: entry.active_offers, amount: entry.amount }
  end
end
