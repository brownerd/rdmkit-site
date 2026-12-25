defmodule Rdmkit.Layers.TypePosterTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.TypePoster

  @params %{
    "background_color" => "ink",
    "columns" => [%{"body" => "Some **bold** text", "title" => "Sample title"}],
    "glyphs" => "Rg",
    "heading" => "Sample heading"
  }

  test "casts its fields" do
    changeset = TypePoster.changeset(%TypePoster{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %TypePoster{}
      |> TypePoster.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="type-poster__layer)
    # heading
    assert html =~ "Sample heading"
    # glyphs
    assert html =~ "Rg"
    # title
    assert html =~ "Sample title"
    assert html =~ "<strong>bold</strong>"
  end

  test "is registered" do
    assert :type_poster in Rdmkit.HomepageLayers.types()
  end
end
