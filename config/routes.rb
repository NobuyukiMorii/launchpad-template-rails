Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # 公開ファイル（service: :public で添付したもの）の URL。本番と staging は CDN から、開発とテストは Rails から配る
  direct :public_file do |file|
    if ENV["CDN_HOST"].present?
      file = file.processed if file.respond_to?(:processed)  # 画像の縮小版は、先に作って置き場に入れておく
      "https://#{ENV["CDN_HOST"]}/#{file.key}"
    elsif file.respond_to?(:processed)
      rails_representation_path(file, only_path: true)  # 画像の縮小版
    else
      rails_blob_path(file, only_path: true)
    end
  end

  # 開発で送ったメールの一覧と中身
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"
end
