Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "*"# Your frontend URL

    resource "*",
      headers: :any,
      methods: [ :get, :post, :put, :patch, :delete, :options, :head ],
      credentials: false  # if you want to allow cookies/auth headers
  end
end
