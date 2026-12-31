.PHONY: update boot private wsl wsltar
boot:
	git add .
	nh os boot '.?submodules=1'
update:
	git pull
	git submodule sync --recursive
	git submodule update --init --recursive
	nh os boot '.?submodules=1'
switch:
	git add .
	nh os switch '.?submodules=1'
iso:
	git add .
	nix build .#nixosConfigurations.SOLOSISO.config.system.build.isoImage
wsltar:
	git add .
	sudo nix run .#nixosConfigurations.SolOS-WSL.config.system.build.tarballBuilder
