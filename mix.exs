defmodule Tessera.MixProject do
  use Mix.Project

  @version "0.3.13"
  @description "DZI deep-zoom + progressive-resolution layer for Fresco image viewers in Phoenix. Generate DZI tile pyramids from images via ImageMagick; render them as a Fresco peer layer that swaps raster resolutions on zoom and streams DZI tiles for deep zoom on gigapixel images."
  @source_url "https://github.com/alexdont/tessera"

  def project do
    [
      app: :tessera,
      version: @version,
      description: @description,
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      docs: docs()
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      # OPEN TO THE END OF 0.x from 0.17, on purpose: a new Fresco reaches a
      # host through `mix deps.update fresco`, with no release of this package
      # in between. Fresco keeps every 0.x release additive (new attributes
      # and handle methods, nothing this package uses renamed or removed) and
      # a breaking change goes out as 1.0.0, which this requirement does not
      # admit. The older lines stay named, each with a patch segment (a
      # two-part `~> 0.5` would itself run to 1.0), so a host locked on one
      # is not forced up.
      {:fresco,
       "~> 0.5.9 or ~> 0.6.0 or ~> 0.7.0 or ~> 0.8.0 or ~> 0.9.0 or ~> 0.10.0 or ~> 0.11.0 or ~> 0.12.0 or ~> 0.13.0 or ~> 0.14.0 or ~> 0.15.0 or ~> 0.16.0 or >= 0.17.0 and < 1.0.0"},
      {:phoenix_live_view, "~> 1.1"},
      {:phoenix_html, "~> 4.0"},
      {:jason, "~> 1.4"},
      {:ex_doc, "~> 0.39", only: :dev, runtime: false}
    ]
  end

  defp package do
    [
      name: "tessera",
      maintainers: ["Alexander Don"],
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url},
      files: ~w(lib priv mix.exs README.md LICENSE CHANGELOG.md)
    ]
  end

  defp docs do
    [
      name: "Tessera",
      source_ref: "v#{@version}",
      source_url: @source_url,
      main: "Tessera",
      extras: ["README.md", "CHANGELOG.md", "LICENSE"]
    ]
  end
end
