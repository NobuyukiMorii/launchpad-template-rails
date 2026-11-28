class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :require_origin_secret

  private

  # 自分の CloudFront を通った通信だけを通す（CloudFront が X-Origin-Secret ヘッダーに付ける合言葉を確かめる）
  # 合言葉が設定されていないとき（開発環境など）は確かめない。Kamal の元気確認（/up）はこのコントローラーを通らない
  def require_origin_secret
    expected_secret = ENV["ORIGIN_SECRET"]
    return if expected_secret.blank?

    received_secret = request.headers["X-Origin-Secret"].to_s
    head :forbidden unless ActiveSupport::SecurityUtils.secure_compare(received_secret, expected_secret)
  end
end
