defmodule Rdmkit.Settings.Entry do
  @moduledoc "The settings entry: a title and four layer lists (Site and Settings, Nav, Redirects, Footer), each a tab in the admin."
  use Ecto.Schema

  @primary_key {:slug, :string, []}

  embedded_schema do
    field(:title, :string)
    embeds_many(:layers, Rdmkit.Settings.SettingsLayer, on_replace: :delete)
    embeds_many(:nav, Rdmkit.Settings.NavLayer, on_replace: :delete)
    embeds_many(:redirects, Rdmkit.Settings.RedirectLayer, on_replace: :delete)
    embeds_many(:footer, Rdmkit.Settings.FooterLayer, on_replace: :delete)
  end

  def changeset(entry, params \\ %{}) do
    entry
    |> Ecto.Changeset.cast(params, [:title])
    |> Ecto.Changeset.validate_required([:title])
    |> Ecto.Changeset.cast_embed(:layers, sort_param: :layer_sort, drop_param: :layer_drop)
    |> Ecto.Changeset.cast_embed(:nav, sort_param: :nav_sort, drop_param: :nav_drop)
    |> Ecto.Changeset.cast_embed(:redirects,
      sort_param: :redirects_sort,
      drop_param: :redirects_drop
    )
    |> Ecto.Changeset.cast_embed(:footer, sort_param: :footer_sort, drop_param: :footer_drop)
    |> put_slug()
  end

  defp put_slug(changeset) do
    case Ecto.Changeset.get_field(changeset, :title) do
      nil -> changeset
      title -> Ecto.Changeset.put_change(changeset, :slug, Slug.slugify(title))
    end
  end
end
