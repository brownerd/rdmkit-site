defmodule Rdmkit.Layers.TypePoster do
  @moduledoc """
  A concert poster: a heading, columns of small text, and the same few letters very large
  in Plex Sans, Serif and Mono, all three standing on one baseline.
  """
  use Layercaker.Layer,
    type: :type_poster,
    title: "Type poster",
    icon: "hero-language",
    description: "Giant letters in three typefaces, on one baseline",
    heading: [level: 2, field: :heading],
    fields: [
      glyphs: [label: "The large letters (1 to 3)", placeholder: "Rg"],
      background_color: [label: "Background", component: :segmented],
      columns: [
        item_label: "Column",
        max: 3,
        noun: "columns",
        fields: [body: [type: "markdown"]]
      ]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    field :glyphs, :string
    field :background_color, Ecto.Enum, values: [:ink, :amber], default: :ink
    embeds_many :columns, Rdmkit.Layers.TypePoster.Column, on_replace: :delete
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:visibility, :heading, :glyphs, :background_color])
    |> Ecto.Changeset.validate_required([:visibility])
    |> Ecto.Changeset.validate_length(:glyphs, max: 3)
    |> Ecto.Changeset.cast_embed(:columns, sort_param: :columns_sort, drop_param: :columns_drop)
    |> Layercaker.Layer.validate_limit(__MODULE__, :columns)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    ~H"""
    <section class={["type-poster__layer", "type-poster__layer--#{@data.background_color}"]}>
      <div class="type-poster__content">
        <h2
          :if={present?(@data.heading)}
          id={Layercaker.Anchors.id(@data.heading)}
          class="sw-display type-poster__heading"
        >
          {@data.heading}
        </h2>
        <ul :if={@data.columns != []} class="type-poster__columns">
          <li :for={column <- @data.columns} class="type-poster__column">
            <h3 :if={present?(column.title)} class="type-poster__title">{column.title}</h3>
            {markdown(column.body)}
          </li>
        </ul>
        <div :if={present?(@data.glyphs)} class="type-poster__glyphs" aria-hidden="true">
          <span :for={face <- ~w(sans serif mono)} class={"type-poster__glyph sw-#{face}"}>
            {@data.glyphs}
          </span>
        </div>
      </div>
    </section>
    """
  end

  defp markdown(nil), do: nil
  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
