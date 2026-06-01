workspace(name = "copy_script")

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

http_archive(
    name = "bazel_skylib",
    url = "https://github.com/bazelbuild/bazel-skylib/releases/download/1.7.1/bazel-skylib-1.7.1.tar.gz",
)

load("@bazel_skylib//:workspace.bzl", "bazel_skylib_workspace")
bazel_skylib_workspace()

http_archive(
    name = "io_tweag_rules_nixpkgs",
    strip_prefix = "rules_nixpkgs-0.13.0",
    url = "https://github.com/tweag/rules_nixpkgs/archive/v0.13.0.tar.gz",
)

load("@io_tweag_rules_nixpkgs//nixpkgs:repositories.bzl", "rules_nixpkgs_dependencies")
rules_nixpkgs_dependencies()

load("@io_tweag_rules_nixpkgs//nixpkgs:nixpkgs.bzl", "nixpkgs_local_repository", "nixpkgs_package", "nixpkgs_cc_configure")

http_archive(
    name = "nixpkgs_source",
    url = "https://github.com/nixos/nixpkgs/archive/refs/tags/24.11.tar.gz",
)

nixpkgs_local_repository(
    name = "nixpkgs",
    nix_file_content = """
        import @nixpkgs_source@ {}
    """,
)

nixpkgs_cc_configure(repository = "@nixpkgs")

http_archive(
    name = "rules_haskell",
    strip_prefix = "rules_haskell-1.0",
    url = "https://github.com/tweag/rules_haskell/archive/v1.0.tar.gz",
)

load("@rules_haskell//haskell:repositories.bzl", "rules_haskell_dependencies")
rules_haskell_dependencies()

load("@rules_haskell//haskell:nixpkgs.bzl", "haskell_register_ghc_nixpkgs")
haskell_register_ghc_nixpkgs(
    version = "9.6.7",
    repository = "@nixpkgs",
    attribute_path = "haskell.compiler.ghc96",
)

nixpkgs_package(
    name = "streamly",
    repository = "@nixpkgs",
    nix_file_content = "import @nixpkgs_source@ {}",
    attribute_path = "haskell.packages.ghc96.streamly",
    build_file_content = """
load("@rules_haskell//haskell:defs.bzl", "haskell_import")
haskell_import(
    name = "streamly",
    visibility = ["//visibility:public"],
)
    """,
)

load("@rules_sh//sh:posix.bzl", "sh_posix_configure")
sh_posix_configure()
