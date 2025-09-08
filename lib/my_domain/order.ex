defmodule MyDomain.Order do
  use Ash.Resource,
    otp_app: :ai_personal_chef,
    domain: MyDomain,
    data_layer: AshPostgres.DataLayer

  require Ash.Sort

  postgres do
    table "orders"
    repo AiPersonalChef.Repo
  end

  actions do
    defaults [:read, create: :*]
  end

  attributes do
    uuid_primary_key :id
  end

  relationships do
    belongs_to :customer, MyDomain.Customer, allow_nil?: false, public?: true
    belongs_to :product, MyDomain.Product, allow_nil?: false, public?: true
  end
end
