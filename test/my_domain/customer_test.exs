defmodule MyDomain.CustomerTest do
  use AiPersonalChef.DataCase

  alias MyDomain.{Customer, Order, Product}

  setup do
    customer = Customer |> Ash.Changeset.for_create(:create) |> Ash.create!()

    product =
      Product |> Ash.Changeset.for_create(:create) |> Ash.create!()

    orders =
      1..2
      |> Enum.map(fn _ ->
        Order
        |> Ash.Changeset.for_create(:create, %{customer_id: customer.id, product_id: product.id})
        |> Ash.create!()
      end)

    %{
      customer: customer,
      product_id: product.id
    }
  end

  test "purchased_products", %{customer: customer} do
    Logger.configure(level: :debug)
    customer = customer |> Ash.load!([:purchased_products])

    assert customer.purchased_products |> Enum.count() == 1
  end
end
