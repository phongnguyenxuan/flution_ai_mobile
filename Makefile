## Flutter - Makefile
help:
	@echo "Available commands:"
	@echo "  make install      - Install Flutter SDK and dependencies"
	@echo "  make get          - Install dependencies"
	@echo "  make clean        - Clean build files"
	@echo "  make gen          - Run code generation once"
	@echo "  make watch        - Run code generation in watch mode"
	@echo "  make test         - Run all tests"
	@echo "  make coverage     - Run tests with coverage"
	@echo "  make lint         - Run dart analyze"


install:
	@fvm use 3.32.0
	@fvm flutter clean
	@fvm flutter pub get

get:
	@fvm flutter pub get

clean:
	@fvm flutter clean
	@fvm flutter pub get

gen:
	dart run build_runner build --delete-conflicting-outputs

watch:
	dart run build_runner watch --delete-conflicting-outputs

test:
	flutter test

coverage:
	flutter test --coverage
	genhtml coverage/lcov.info -o coverage/html
	open coverage/html/index.html

lint:
	flutter analyze
	dart format --set-exit-if-changed .

format:
	dart format .

run:
	@if [ -z "$(word 2,$(MAKECMDGOALS))" ]; then \
		echo "Usage: make run dev|prod|stag"; \
		exit 1; \
	else \
		FLAVOR=$(word 2,$(MAKECMDGOALS)); \
		fvm flutter run --flavor $$FLAVOR -t lib/apps/main_$$FLAVOR.dart; \
	fi

# Để tránh lỗi khi gọi make với nhiều target
%::
	@:
