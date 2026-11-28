# 動作確認用のトップページ
class HomeController < ApplicationController
  def index
    @server_time = Time.current
    @database_version = ActiveRecord::Base.connection.select_value("SHOW server_version")
    @visit_count = Rails.cache.increment("visit_count")
  end
end
