dev:
    echo "This will constantly build and copy executable to ./out/describetime"
    bun run build:watch

build:
    bun run build

ship: build

check:
    bun check

lint: check
    bun run format

format: lint

install:
    bun install

outdated:
    bun outdated

test:
    bun test

release:
    bun run release

upgrade:
    bun update --interactive --minimum-release-age=86400 && bun install

