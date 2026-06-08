namespace :delete_reported do
  desc "Delete articles with 6 or more reports"
  task call: :environment do
    Article.where("reports >= 6").destroy_all
  end
end