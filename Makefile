.PHONY: update boot private wsl wsltar
boot:
	git add .
	nh os boot .
update:
	git add .
	nh os switch .
private:
	git add .
	nh os boot '.?submodules=1'
server:
	git pull
	git submodule sync --recursive
	git submodule update --init --recursive
	nh os boot '.?submodules=1'
iso:
	git add .
	nix build .#nixosConfigurations.SOLOSISO.config.system.build.isoImage
wsltar:
	git add .
	sudo nix run .#nixosConfigurations.SolOS-WSL.config.system.build.tarballBuilder
