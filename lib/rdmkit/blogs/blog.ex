defmodule Rdmkit.Blogs.Blog do
  @moduledoc """
  One blog: a title, metadata (status, created date), SEO and layers.
  Plain Ecto: add the fields you need, and cast them in `changeset/2`.
  """
  use Ecto.Schema

  @primary_key {:slug, :string, []}
  @derive {Phoenix.Param, key: :slug}

  embedded_schema do
    field(:title, :string)
    field(:tags, {:array, :string}, default: [])

    # the slug of the post's first visible Author layer (Layercaker.Authors.put_author/1)
    field(:author, :string, virtual: true)

    embeds_one(:metadata, Layercaker.Schema.Metadata, on_replace: :update)
    embeds_one(:seo, Layercaker.Schema.Seo, on_replace: :update)
    embeds_many(:layers, Rdmkit.Pages.PageLayer, on_replace: :delete)
  end

  def changeset(%__MODULE__{} = entry, params \\ %{}) do
    entry
    |> Ecto.Changeset.cast(params, [:title, :tags])
    |> Ecto.Changeset.validate_required([:title])
    |> Ecto.Changeset.cast_embed(:metadata)
    |> Ecto.Changeset.cast_embed(:seo)
    |> Ecto.Changeset.cast_embed(:layers, sort_param: :layer_sort, drop_param: :layer_drop)
    |> Layercaker.Authors.put_author()
    |> put_slug()
  end

  # the slug (and so the file name and URL) follows the title
  defp put_slug(changeset) do
    case Ecto.Changeset.get_field(changeset, :title) do
      nil -> changeset
      title -> Ecto.Changeset.put_change(changeset, :slug, Slug.slugify(title))
    end
  end
end
