# bboxy450-plugins: every plugin builds to one WASM file in dist/.
# Policy and credit: ATTRIBUTION.md.
.PHONY: wasm test clean
GITKB_BIN ?= $(shell command -v git-kb 2>/dev/null)

wasm:
	@set -eu; mkdir -p dist; \
	(cd imsorrydave && cargo build --locked --release --target wasm32-unknown-unknown); \
	cp imsorrydave/target/wasm32-unknown-unknown/release/bboxy450_harness_plugin_imsorrydave.wasm dist/imsorrydave.wasm; \
	(cd gitkb && BBOXY_GITKB_BIN='$(GITKB_BIN)' cargo build --locked --release --target wasm32-wasip1); \
	cp gitkb/target/wasm32-wasip1/release/bboxy450-term-data_source-gitkb.wasm dist/bboxy450-term-data_source-gitkb.wasm; \
	(cd dist && { shasum -a 256 *.wasm 2>/dev/null || sha256sum *.wasm; } > SHA256SUMS && cat SHA256SUMS)

test:
	@set -eu; (cd imsorrydave && cargo test --locked); (cd gitkb && cargo test --locked --bin bboxy450-term-data_source-gitkb)

clean:
	rm -rf dist imsorrydave/target gitkb/target
