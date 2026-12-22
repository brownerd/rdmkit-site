defmodule Rdmkit.Homepages.Page do
  @moduledoc "A homepage. It's plain Ecto: add the fields you need."
  use Ecto.Schema

  embedded_schema do
    field(:title, :string)
    field(:slug, :string)
    # used by the admin editor
    field(:layer_sort, {:array, :integer}, virtual: true)

    embeds_one(:metadata, Layercaker.Schema.Metadata, on_replace: :update)
    embeds_one(:seo, Layercaker.Schema.Seo, on_replace: :update)
    embeds_many(:layers, Rdmkit.Homepages.PageLayer, on_replace: :delete)
  end

  def changeset(page, params \\ %{}) do
    page
    |> Ecto.Changeset.cast(params, [:title, :slug, :layer_sort])
    |> Ecto.Changeset.validate_required([:title])
    |> Ecto.Changeset.cast_embed(:metadata)
    |> Ecto.Changeset.cast_embed(:seo)
    |> Ecto.Changeset.cast_embed(:layers, sort_param: :layer_sort, drop_param: :layer_drop)
    |> put_slug()
  end

  defp put_slug(changeset) do
    case Ecto.Changeset.get_field(changeset, :title) do
      nil -> changeset
      title -> Ecto.Changeset.put_change(changeset, :slug, Slug.slugify(title))
    end
  end
end
