.PHONY: app run install test package clean

# Command Line Tools does not put Swift Testing on the default search path.
# The macro plugin can also drop off incremental rebuilds, so we pass it explicitly.
CLT_DIR := /Library/Developer/CommandLineTools
CLT_TESTING_FRAMEWORKS := $(CLT_DIR)/Library/Developer/Frameworks
CLT_TESTING_LIBS := $(CLT_DIR)/Library/Developer/usr/lib
CLT_TESTING_PLUGINS := $(CLT_DIR)/usr/lib/swift/host/plugins/testing
TEST_FLAGS := $(if $(filter $(CLT_DIR),$(shell xcode-select -p 2>/dev/null)),\
	-Xswiftc -F -Xswiftc $(CLT_TESTING_FRAMEWORKS) \
	-Xlinker -rpath -Xlinker $(CLT_TESTING_FRAMEWORKS) \
	-Xlinker -rpath -Xlinker $(CLT_TESTING_LIBS) \
	-Xswiftc -plugin-path -Xswiftc $(CLT_TESTING_PLUGINS))

test:
	swift test $(TEST_FLAGS)

app:
	./scripts/bundle.sh

run: app
	open build/Lidless.app

install: app
	rm -rf /Applications/Lidless.app
	cp -R build/Lidless.app /Applications/
	open /Applications/Lidless.app

# make package VERSION=1.2.0
package:
	@test -n "$(VERSION)" || (echo "usage: make package VERSION=x.y.z" && exit 1)
	./scripts/package.sh $(VERSION)
clean:
	rm -rf .build build
