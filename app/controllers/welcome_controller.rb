class WelcomeController < ApplicationController

  # Basic authentication. The browser will be responsable for prompting the user for
  # credentials.
  # Weak security, not recomended.

  #  http_basic_authenticate_with name: "asdf", password: "1234"

  def index
  end
end
