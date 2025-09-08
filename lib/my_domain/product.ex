defmodule MyDomain.Product do
  use Ash.Resource,
    otp_app: :ai_personal_chef,
    domain: MyDomain,
    data_layer: AshPostgres.DataLayer

  require Ash.Sort

  postgres do
    table "products"
    repo AiPersonalChef.Repo
  end

  actions do
    defaults [:read, create: :*]
  end

  preparations do
    # This causes distinct not to work
    prepare build(sort: [:id])
  end

  attributes do
    uuid_primary_key :id
  end

  relationships do
    has_many :orders, MyDomain.Order do
      public? true
    end
  end
end
