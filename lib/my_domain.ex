defmodule MyDomain do
  use Ash.Domain,
    otp_app: :ai_personal_chef

  resources do
    resource MyDomain.Customer
    resource MyDomain.Order
    resource MyDomain.Product
  end
end
