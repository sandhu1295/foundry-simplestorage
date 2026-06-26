
# Sepolia Deployment Command using keystore account 'myAccount'
-include .env

deploy-sepolia:
	forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage --rpc-url $(SEPOLIA_RPC_URL) --account myAccount --broadcast -vvvv