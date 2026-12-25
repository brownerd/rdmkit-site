defmodule Rdmkit.Layers.MarkHeroTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.MarkHero

  @params %{
    "button_label" => "Sample button label",
    "button_url" => "/about",
    "heading" => "Sample heading",
    "specs" => "Sample specs",
    "subtitle" => "Sample subtitle"
  }

  test "casts its fields" do
    changeset = MarkHero.changeset(%MarkHero{}, @params)
    assert changeset.valid?
  end

  test "renders" do
    html =
      %MarkHero{}
      |> MarkHero.changeset(@params)
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()

    assert html =~ ~s(class="mark-hero__layer)
    # heading
    assert html =~ "Sample heading"
    # subtitle
    assert html =~ "Sample subtitle"
    # specs
    assert html =~ "Sample specs"
    # button_label
    assert html =~ "Sample button label"
    # button_url
    assert html =~ "/about"
  end

  test "is registered" do
    assert :mark_hero in Rdmkit.HomepageLayers.types()
  end
end
