defmodule Rdmkit.Layers.GridLabTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.GridLab

  @params %{
    "body" => "Some **bold** text",
    "heading" => "Sample heading",
    "intro" => "Sample intro",
    "title" => "Sample title"
  }

  test "casts its fields" do
    changeset = GridLab.changeset(%GridLab{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %GridLab{}
      |> GridLab.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="grid-lab__layer)
    # heading
    assert html =~ "Sample heading"
    # intro
    assert html =~ "Sample intro"
    # title
    assert html =~ "Sample title"
    assert html =~ "<strong>bold</strong>"
  end

  test "is registered" do
    assert :grid_lab in Rdmkit.HomepageLayers.types()
  end
end
