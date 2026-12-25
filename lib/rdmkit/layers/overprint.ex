defmodule Rdmkit.Layers.Overprint do
  @moduledoc """
  A word broken over a few lines and printed twice, in two inks a little out of register,
  so a third color appears where they overlap. A short text sits beside it.
  """
  use Layercaker.Layer,
    type: :overprint,
    title: "Overprint",
    icon: "hero-printer",
    description: "Huge type printed in two overlapping inks",
    heading: [level: 2, field: :heading],
    fields: [
      heading: [label: "Heading (read by screen readers and search)"],
      lines: [type: "textarea", rows: 3, label: "The large type, line by line (at most 3)"],
      aside: [type: "textarea", rows: 4, label: "Text beside it (optional)"],
      link_label: [label: "Link text (optional)", group: "Link"],
      link_url: [label: "Link", link: true, group: "Link"]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    field :lines, :string
    field :aside, :string
    field :link_label, :string
    field :link_url, :string
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(
      params,
      [:visibility, :heading, :lines, :aside, :link_label, :link_url]
    )
    |> Ecto.Changeset.validate_required([:visibility])
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    assigns =
      assign(assigns,
        lines: assigns.data.lines |> to_string() |> String.split("\n", trim: true) |> Enum.take(3)
      )

    ~H"""
    <section class="overprint__layer">
      <div class="overprint__content">
        <h2
          :if={present?(@data.heading)}
          id={Layercaker.Anchors.id(@data.heading)}
          class="overprint__heading"
        >
          {@data.heading}
        </h2>
        <div class="overprint__type" aria-hidden="true">
          <span :for={line <- @lines} class="overprint__line" data-text={line}>{line}</span>
        </div>
        <div class="overprint__aside">
          <p :if={present?(@data.aside)}>{@data.aside}</p>
          <p :if={present?(@data.link_label) and present?(@data.link_url)}>
            <a href={@data.link_url}>{@data.link_label}</a>
          </p>
        </div>
      </div>
    </section>
    """
  end

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
