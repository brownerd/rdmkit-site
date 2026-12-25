defmodule Rdmkit.Layers.ColumnStripes do
  @moduledoc """
  Bands of color side by side, each with a text in its own typeface and size, and one
  word in very large type across all of them. Every column's lines share their baselines.
  """
  use Layercaker.Layer,
    type: :column_stripes,
    title: "Column stripes",
    icon: "hero-view-columns",
    description: "Columns in different type, sharing baselines, with a word across them",
    heading: [level: 2, field: :heading],
    fields: [
      heading: [label: "The word across the columns"],
      items: [
        item_label: "Column",
        max: 3,
        noun: "columns",
        fields: [
          label: [placeholder: "Plex Serif, large"],
          text: [type: "textarea", rows: 5],
          face: [label: "Typeface"],
          size: [label: "Size"]
        ]
      ]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    embeds_many :items, Rdmkit.Layers.ColumnStripes.Item, on_replace: :delete
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:visibility, :heading])
    |> Ecto.Changeset.validate_required([:visibility])
    |> Ecto.Changeset.cast_embed(:items, sort_param: :items_sort, drop_param: :items_drop)
    |> Layercaker.Layer.validate_limit(__MODULE__, :items)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    ~H"""
    <section class="column-stripes__layer">
      <h2
        :if={present?(@data.heading)}
        id={Layercaker.Anchors.id(@data.heading)}
        class="column-stripes__heading"
      >
        {@data.heading}
      </h2>
      <ul :if={@data.items != []} class="column-stripes__items">
        <li :for={item <- @data.items} class="column-stripes__item">
          <p :if={present?(item.label)} class="column-stripes__label">{item.label}</p>
          <p
            :if={present?(item.text)}
            class={["column-stripes__text", "sw-#{item.face}", "column-stripes__text--#{item.size}"]}
          >
            {item.text}
          </p>
        </li>
      </ul>
    </section>
    """
  end

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
