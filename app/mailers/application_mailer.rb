class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("MAIL_FROM", "no-reply@localhost")  # 本番と staging は deploy.yml から渡す
  layout "mailer"
end
