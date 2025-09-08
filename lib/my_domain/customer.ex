defmodule MyDomain.Customer do
  use Ash.Resource,
    otp_app: :ai_personal_chef,
    domain: MyDomain,
    data_layer: AshPostgres.DataLayer

  require Ash.Sort

  postgres do
    table "customers"
    repo AiPersonalChef.Repo
  end

  actions do
    defaults [:read, create: :*]
  end

  attributes do
    uuid_primary_key :id
  end

  relationships do
    has_many :orders, MyDomain.Order do
      public? true
    end

    # Contrived example to show the bug
    has_many :purchased_products, MyDomain.Product do
      public? true
      no_attributes? true
      filter expr(orders.customer_id == parent(id))
    end
  end
end
