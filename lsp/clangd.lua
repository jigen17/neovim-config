return {
  cmd = { "clangd", "--background-index" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  root_markers = { "CMakeLists.txt", ".clangd", ".git" },
}
