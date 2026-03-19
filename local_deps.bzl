def _eigen_repo_impl(repository_ctx):
    path = repository_ctx.attr.path
    repository_ctx.symlink(path + "/Eigen", "Eigen")
    repository_ctx.symlink(path + "/unsupported", "unsupported")
    repository_ctx.file("BUILD.bazel", """\
load("@rules_cc//cc:defs.bzl", "cc_library")

cc_library(
    name = "eigen",
    hdrs = glob([
        "Eigen/**",
        "unsupported/Eigen/**",
    ]),
    includes = ["."],
    visibility = ["//visibility:public"],
)
""")

_eigen_repo = repository_rule(
    implementation = _eigen_repo_impl,
    attrs = {
        "path": attr.string(mandatory = True),
    },
)

def _local_deps_impl(module_ctx):
    _eigen_repo(
        name = "eigen",
        path = "D:/Cpp_Lib/eigen-5.0.0",
    )

local_deps = module_extension(
    implementation = _local_deps_impl,
)
