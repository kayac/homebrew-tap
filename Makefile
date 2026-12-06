create/%:
	maltmill new -w kayac/$*

update/%:
	maltmill -w $*.rb

update-all:
	grep -l darwin *.rb | grep -v @ | xargs -n 1 maltmill -w

# Homebrew no longer installs formulae from file paths, so copy the formula
# into a temporary local tap and install it from there. The tap and the trust
# entry added by the install are removed afterwards.
TEST_TAP = kayac/tap-test
TEST_TAP_DIR = $(shell brew --repository)/Library/Taps/kayac/homebrew-tap-test

test/%.rb:
	mkdir -p $(TEST_TAP_DIR)
	cp $*.rb $(TEST_TAP_DIR)/
	brew install --formula --build-from-source $(TEST_TAP)/$*; \
		rc=$$?; rm -rf $(TEST_TAP_DIR); brew untrust --formula $(TEST_TAP)/$* >/dev/null 2>&1; exit $$rc
