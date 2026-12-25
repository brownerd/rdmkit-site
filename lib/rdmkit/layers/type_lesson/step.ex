defmodule Rdmkit.Layers.TypeLesson.Step do
  @moduledoc """
  One step of a `Rdmkit.Layers.TypeLesson`: a heading, some text, a button that fixes one
  thing on the page (`action`), and the text that follows from it.
  """
  use Ecto.Schema
  import Ecto.Changeset
  alias Layercaker.Schema.Layers.ListItem

  # the key identifies the item in the editor (see Layercaker.Schema.Layers.ListItem)
  @primary_key {:key, :string, autogenerate: false}

  embedded_schema do
    field :heading, :string
    field :subheading, :string
    field :before, :string
    field :image_path, :string
    field :alt, :string

    field :action, Ecto.Enum,
      values: [:none, :spacing, :hierarchy, :colors, :measure, :grid, :rhythm, :snap, :face],
      default: :none

    field :button, :string
    field :after, :string
  end

  def changeset(item, params) do
    item
    |> cast(params, [
      :key,
      :heading,
      :subheading,
      :before,
      :image_path,
      :alt,
      :action,
      :button,
      :after
    ])
    |> ListItem.validate_image(:image_path)
    |> ListItem.put_key()
  end
end
