# ========================
# tools/foundry.sh — Foundry (Solidity/Blockchain)
# ========================
# PURPOSE : Add Foundry to PATH and load smart contract dev aliases.
# WHY SEPARATE FILE: Foundry has its own bin directory (~/.foundry/bin)
#   and a distinct toolchain (forge, cast, anvil, chisel).
#   Isolating here means your blockchain dev tools don't interfere
#   with your other stacks.
# FOUNDRY TOOLS:
#   forge  : build, test, deploy smart contracts
#   cast   : interact with EVM — send transactions, read state
#   anvil  : local EVM node for development (like Hardhat node)
#   chisel : Solidity REPL
# ========================

# --- Guard: skip if foundry not installed ---
[ -d "$HOME/.foundry/bin" ] || return 0

# --- Add Foundry to PATH ---
add_to_path "$HOME/.foundry/bin"

# --- Forge: smart contract build and test ---
alias fb='forge build'                  # compile contracts
alias ft='forge test'                   # run all tests
alias ftv='forge test -vvv'            # verbose test (shows logs and traces)
alias ftw='forge test --watch'         # watch mode — re-run on file change
alias ftr='forge test --match-test'    # run specific test by name
alias fdeploy='forge script'           # deploy using a script
alias fclean='forge clean'             # remove build artifacts
alias fsnap='forge snapshot'           # generate gas snapshot
alias fsize='forge build --sizes'      # show contract sizes (must be <24KB)
alias ffmt='forge fmt'                 # format Solidity files

# --- Cast: EVM interaction ---
alias cblock='cast block latest'       # latest block info
alias cbalance='cast balance'          # ETH balance of address
alias ccall='cast call'                # call a contract function (read)
alias csend='cast send'                # send a transaction (write)
alias cencode='cast calldata'          # encode function calldata
alias cdecode='cast abi-decode'        # decode calldata
alias c4byte='cast 4byte'             # look up function selector

# --- Anvil: local EVM node ---
# al    : start local node with default settings
# alfork: fork mainnet at latest block (for testing with real state)
# Usage: alfork https://eth-mainnet.alchemyapi.io/v2/YOUR_KEY
alias al='anvil'
alias alfork='anvil --fork-url'

# --- Chisel: Solidity REPL ---
alias chisel='chisel'                  # just making it explicit

# --- Foundry update ---
alias foundryup='foundryup'            # update foundry to latest
