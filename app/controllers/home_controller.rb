# 動作確認用の入口。サーバー・DB・キャッシュがつながっているかを JSON で返す
class HomeController < ApplicationController
  def index
    render json: {
      app: "launchpad-template-rails",
      server_time: Time.current,
      database_version: ActiveRecord::Base.connection.select_value("SHOW server_version"),
      visit_count: Rails.cache.increment("visit_count"),  # Valkey に記録した、ここを開いた回数
      version: ENV.fetch("KAMAL_VERSION", "unknown")  # 本番に出ているコミット（Kamal がコンテナに渡す）
    }
  end
end
