workspace(name = "tmux_paste")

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

load("@io_tweag_rules_nixpkgs//nixpkgs:nixpkgs.bzl", "nixpkgs_git_repository", "nixpkgs_cc_configure", "nixpkgs_package")

nixpkgs_git_repository(
    name = "nixpkgs",
    remote = "https://github.com/nixos/nixpkgs",
    revision = "8b27c1239e5c421a2bbc2c65d52e4a6fbf2ff296",
)

nixpkgs_cc_configure(repository = "@nixpkgs")

# Fetch Python from Nixpkgs hermetically
nixpkgs_package(
    name = "nix_python3",
    repository = "@nixpkgs",
    attribute_path = "python3",
    build_file_content = """
exports_files(["bin/python3"])
filegroup(
    name = "files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
""",
)

http_archive(
    name = "rules_haskell",
    strip_prefix = "rules_haskell-1.0",
    url = "https://github.com/tweag/rules_haskell/archive/v1.0.tar.gz",
)

load("@rules_haskell//haskell:repositories.bzl", "rules_haskell_dependencies")
rules_haskell_dependencies()

load("@rules_haskell//haskell:nixpkgs.bzl", "haskell_register_ghc_nixpkgs")

haskell_register_ghc_nixpkgs(
    name = "haskell_toolchain",
    version = "9.6.6",
    nix_file = "//:haskell_libraries.nix",
    repository = "@nixpkgs",
)

load("@rules_sh//sh:posix.bzl", "sh_posix_configure")
sh_posix_configure()

# Register the Python toolchain defined in our root BUILD file
register_toolchains("//:python_toolchain")
