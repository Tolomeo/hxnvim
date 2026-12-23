SRC_DIR=input
DIST_DIR=dist

JSON_EXTERNAL_SOURCES_DIR:=external/anydev.nvim/out/export2
JSON_EXTERNAL_SOURCES_DIRS:=$(shell find $(JSON_EXTERNAL_SOURCES_DIR) -type d)
JSON_EXTERNAL_SOURCES:=$(shell find $(JSON_EXTERNAL_SOURCES_DIR) -type f -name "*.json")

JSON_SOURCES_DIR:=$(SRC_DIR)/runtime
JSON_SOURCES:=$(patsubst $(JSON_EXTERNAL_SOURCES_DIR)/%, $(JSON_SOURCES_DIR)/%, $(JSON_EXTERNAL_SOURCES))

TXT_SOURCES:=$(shell find $(SRC_DIR)/helper -type f -name "*.txt")

HX_SOURCES:=$(shell find hxnvim -type f -name "*.hx")

BUILD:=$(DIST_DIR)/nvim/.build

define HAXE
	docker run --rm \
		--volume "$(shell pwd)":/src \
		--workdir /src \
		haxe:4.3-alpine sh -c "$(strip $(1))"
endef

all: install

$(JSON_SOURCES_DIR): $(JSON_EXTERNAL_SOURCES_DIRS) $(JSON_EXTERNAL_SOURCES)
	@echo "::> Copying json file sources"
	@rm -rf $@
	@mkdir $@
	@$(MAKE) $(JSON_SOURCES)

$(JSON_SOURCES_DIR)/%: $(JSON_EXTERNAL_SOURCES_DIR)/%
	@mkdir -p $(dir $@)
	cp $< $@

$(BUILD): $(JSON_SOURCES_DIR) $(TXT_SOURCES) $(HX_SOURCES)
	@echo "::> Building externs"
	@$(call HAXE, haxe build.hxml)
	@touch $@

.PHONY=run
run:
	@$(MAKE) $(BUILD)

.PHONY=install
install:
	@echo "::> Initialising submodules"
	@git submodule update --init --recursive
	@echo "::> Installing dependencies"
	@$(call HAXE, haxelib newrepo && haxelib install --always build.hxml)

.PHONY=clean
clean:
	@echo "::> Cleaning output files"
	rm -rf $(JSON_SOURCES_DIR)
	mkdir $(JSON_SOURCES_DIR)
	rm -rf $(shell dirname $(BUILD))
	mkdir $(shell dirname $(BUILD))
