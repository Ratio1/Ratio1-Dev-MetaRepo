.PHONY: help doctor init-public init-private init-all status sync-urls update-to-recorded rights test

help:
	@./scripts/ratio1-meta help

doctor:
	@./scripts/ratio1-meta doctor

init-public:
	@./scripts/ratio1-meta init-public

init-private:
	@./scripts/ratio1-meta init-private

init-all:
	@./scripts/ratio1-meta init-all

status:
	@./scripts/ratio1-meta status

sync-urls:
	@./scripts/ratio1-meta sync-urls

update-to-recorded:
	@./scripts/ratio1-meta update-to-recorded

rights:
	@./scripts/ratio1-meta rights public

test:
	@bash tests/ratio1-meta-test.sh
