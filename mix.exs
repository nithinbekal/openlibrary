defmodule Openlibrary.Mixfile do
  use Mix.Project

  def project do
    [app: :openlibrary,
     version: "0.3.0",
     elixir: "~> 1.17",
     deps: deps(),
     description: "Elixir client for Open Library REST API",
     package: package(),
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Openlibrary, []}
    ]
  end

  defp deps do
    [
      {:httpoison, "~> 3.0"},
      {:isbn, "~> 0.2.0"},
      {:poison, "~> 5.0"},

      {:ex_doc, "~> 0.40", only: :dev, runtime: false},
      {:meck, "~> 1.2", only: :test},
    ]
  end

  def package do
    [ name: :openlibrary,
      files: ["lib", "mix.exs", "README.md", "CHANGELOG.md"],
      maintainers: ["Nithin Bekal"],
      licenses: ["MIT"],
      links: %{"Github" => "https://github.com/nithinbekal/openlibrary"},
    ]
  end
end
