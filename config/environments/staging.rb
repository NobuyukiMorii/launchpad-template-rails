# テスト環境。本番の設定をそのまま読み込み、テスト環境だけ変えたい所をここで上書きする
require_relative "production"

Rails.application.configure do
  # 本番より細かくログを出し、調べものをしやすくする
  config.log_level = ENV.fetch("RAILS_LOG_LEVEL", "debug")
end
