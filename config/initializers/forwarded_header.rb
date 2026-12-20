# Render 環境では Forwarded ヘッダーを削除し、
# X-Forwarded-For を使ってクライアント IP を判定する
class RemoveForwardedHeader
  def initialize(app)
    @app = app
  end

  def call(env)
    env.delete("HTTP_FORWARDED")
    @app.call(env)
  end
end

if ENV["RENDER"] == "true"
  Rails.application.config.middleware.insert_before(
    ActionDispatch::RemoteIp,
    RemoveForwardedHeader,
  )
end
