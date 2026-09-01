if bootstrap = System.get_env("MIX_WORKSPACE_OPS_BOOTSTRAP"), do: Code.require_file(bootstrap)

defmodule AITrace.MixProject do
  use Mix.Project

  @version "0.2.0"
  @source_url "https://github.com/nshkrdotcom/AITrace"

  def project do
    [
      app: :aitrace,
      version: @version,
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      description: description(),
      package: package(),
      docs: docs(),
      dialyzer: [plt_core_path: "_build/plts/core"],
      name: "AITrace",
      source_url: @source_url,
      homepage_url: @source_url
    ]
  end

  def cli do
    [
      preferred_envs: [
        ci: :test,
        credo: :dev,
        dialyzer: :dev,
        docs: :dev
      ]
    ]
  end

  def application do
    [
      extra_applications: [:logger, :crypto],
      mod: {AITrace.Application, []}
    ]
  end

  defp deps do
    [
      workspace_dep({:ground_plane_contracts, "~> 0.1.0"}),
      {:jason, "~> 1.4"},
      {:telemetry, "~> 1.3"},
      {:ex_doc, "~> 0.40.0", only: [:dev, :test], runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false}
    ]
  end

  defp description do
    """
    The unified observability layer for the AI Control Plane, delivering full-fidelity tracing for AI agent reasoning, tool calls, and state transitions.
    """
  end

  defp aliases do
    [
      ci: [
        "deps.get",
        "format --check-formatted",
        "compile --warnings-as-errors",
        "test",
        "credo --strict",
        "dialyzer --format short",
        "docs"
      ]
    ]
  end

  defp docs do
    [
      main: "readme",
      name: "AITrace",
      source_ref: "v#{@version}",
      source_url: @source_url,
      homepage_url: @source_url,
      assets: %{"assets" => "assets"},
      logo: "assets/ai_trace.svg",
      extras: [
        "README.md",
        "guides/generalized_stack.md",
        "guides/qc_and_operations.md",
        "guides/code_smell_remediation.md",
        "CHANGELOG.md",
        "LICENSE"
      ],
      groups_for_extras: [
        Guides: [
          "README.md",
          "guides/generalized_stack.md",
          "guides/qc_and_operations.md",
          "guides/code_smell_remediation.md"
        ],
        "Release Notes": ["CHANGELOG.md"],
        Legal: ["LICENSE"]
      ]
    ]
  end

  defp workspace_dep(committed) do
    if function_exported?(MixWorkspaceOpsBootstrap, :dep, 2),
      do: apply(MixWorkspaceOpsBootstrap, :dep, [committed, __DIR__]),
      else: committed
  end

  defp package do
    [
      name: "aitrace",
      description: description(),
      files: ~w(lib mix.exs README.md CHANGELOG.md LICENSE assets guides AGENTS.md),
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Documentation" => "https://hexdocs.pm/aitrace",
        "Changelog" => "#{@source_url}/blob/main/CHANGELOG.md"
      },
      maintainers: ["nshkrdotcom"]
    ]
  end
end
