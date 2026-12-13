defmodule LemieuxSystemOneCompaction.MixProject do
  use Mix.Project

  def project do
    [
      app: :lemieux_systemone_compaction,
      version: "0.1.0",
      elixir: "~> 1.19",
      description: "Cost-aware System One context projection for Lemieux agents",
      package: [
        licenses: ["Apache-2.0"],
        links: %{"GitHub" => "https://github.com/houllette/lemieux_systemone_compaction"},
        files: ~w(lib mix.exs README.md LICENSE NOTICE)
      ],
      elixirc_paths: if(Mix.env() == :test, do: ["lib", "test/support"], else: ["lib"]),
      deps: [
        lemieux(),
        {:req_llm, "~> 1.32"},
        {:dotenvy, "~> 1.2"}
      ],
      aliases: [
        check: [
          "format --check-formatted",
          "compile --warnings-as-errors",
          "test --warnings-as-errors --raise"
        ]
      ]
    ]
  end

  # `check` runs `test`, so it must start in :test. Without this, CI passed only
  # because the workflow exports MIX_ENV=test, while scripts/check_example.sh
  # and `mix precommit.full` failed with "mix test is running in the dev
  # environment".
  def cli, do: [preferred_envs: [check: :test]]

  def application, do: [extra_applications: [:logger, :crypto]]
  # The Lemieux compatibility job checks this pinned repository against
  # the candidate host. A production build always uses the published spec.
  defp lemieux do
    case {Mix.env(), System.get_env("LEMIEUX_EXTENSION_BASE")} do
      {:test, path} when is_binary(path) -> {:lemieux, path: path}
      _ -> {:lemieux, "~> 1.4"}
    end
  end
end
