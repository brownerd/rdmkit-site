defmodule Rdmkit.Layers.SwissIndexTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.SwissIndex

  @params %{
    "heading" => "Sample heading",
    "intro" => "Sample intro",
    "items" => [
      %{
        "body" => "Some **bold** text",
        "keys" => "Sample keys",
        "name" => "Sample name",
        "title" => "Sample title",
        "url" => "/about"
      }
    ]
  }

  test "casts its fields" do
    changeset = SwissIndex.changeset(%SwissIndex{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %SwissIndex{}
      |> SwissIndex.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="swiss-index__layer)
    # heading
    assert html =~ "Sample heading"
    # intro
    assert html =~ "Sample intro"
    # name
    assert html =~ "Sample name"
    # title
    assert html =~ "Sample title"
    # keys
    assert html =~ "Sample keys"
    assert html =~ "<strong>bold</strong>"
    # url
    assert html =~ "/about"
  end

  test "is registered" do
    assert :swiss_index in Rdmkit.HomepageLayers.types()
  end
end
