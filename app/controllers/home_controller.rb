# 動作確認用のトップページ
class HomeController < ApplicationController
  def index
    @server_time = Time.current
  end
end
