# upstream-sync config for GNP50/qdrant
UPSTREAM_URL=https://github.com/qdrant/qdrant
MIRROR_BRANCH=master
MIRROR_UPSTREAM=master
# spanscope-perf is built on upstream's development branch "dev".
BRANCHES=(spanscope-perf:dev)
# qdrant builds are heavy: at most 2 attempts per run.
MAX_TRIES=2

test_cmd() {
  # The crates the spanscope-perf commits touch.
  cargo test -p segment -p quantization -p sparse --lib
}
