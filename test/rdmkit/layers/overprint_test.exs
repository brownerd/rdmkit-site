defmodule Rdmkit.Layers.OverprintTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.Overprint

  @params %{
    "aside" => "Sample aside",
    "heading" => "Sample heading",
    "lines" => "Sample lines",
    "link_label" => "Sample link label",
    "link_url" => "/about"
  }

  test "casts its fields" do
    changeset = Overprint.changeset(%Overprint{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %Overprint{}
      |> Overprint.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="overprint__layer)
    # heading
    assert html =~ "Sample heading"
    # lines
    assert html =~ "Sample lines"
    # aside
    assert html =~ "Sample aside"
    # link_label
    assert html =~ "Sample link label"
    # link_url
    assert html =~ "/about"
  end

  test "is registered" do
    assert :overprint in Rdmkit.HomepageLayers.types()
  end
end
