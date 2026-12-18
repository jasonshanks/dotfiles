# oc is an alias for opencode (see functions). This file shadows fish's built-in oc.fish, which is
# for OpenShift's oc and runs `oc completion fish | source`. With oc as opencode that sources
# opencode's help text, which creates stray files named "[flags]" and "]" in the current directory.
complete -c oc -w opencode
