defmodule Rdmkit.Layers.ColumnStripesTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.ColumnStripes

  @params %{
    "heading" => "Sample heading",
    "items" => [
      %{"face" => "sans", "label" => "Sample label", "size" => "small", "text" => "Sample text"}
    ]
  }

  test "casts its fields" do
    changeset = ColumnStripes.changeset(%ColumnStripes{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %ColumnStripes{}
      |> ColumnStripes.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="column-stripes__layer)
    # heading
    assert html =~ "Sample heading"
    # label
    assert html =~ "Sample label"
    # text
    assert html =~ "Sample text"
  end

  test "is registered" do
    assert :column_stripes in Rdmkit.HomepageLayers.types()
  end
end
