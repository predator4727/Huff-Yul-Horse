// solc --strict-assembly --optimize --optimize-runs 20000 ./HorseStoreYul.yul --bin | grep 60

object "HorseStoreYul" {
    code {
        // Contract deployment code
        datacopy(0, dataoffset("runtime"), datasize("runtime"))
        return(0, datasize("runtime")) 
    }
    object "runtime" {
        code {
            // function dispather
            switch selector()
            // updateHorse(uint256)
            case 0xcdfead2e {
                storeNumber(decodeAsUInt(0))
            }
            case  0xe026c017 {
                returnUint(readNumber())
            }
            default {
                revert(0, 0)
            }

            function storeNumber(newNumber) {
                sstore(0, newNumber)
            }

            function readNumber() -> storedNumber {
                storedNumber := sload(0)
            }

            /* -- decoding functions -- */
            function selector() -> s {
                s := div(calldataload(0), 0x100000000000000000000000000000000000000000000000000000000)
            }

            function decodeAsUInt(offset) -> v {
                let positionInCallData := add(4, mul(offset, 0x20))
                if lt(calldatasize(), add(positionInCallData, 0x20)) {
                    revert(0, 0)
                }
                v := calldataload(positionInCallData)
            }

            function returnUint(v) {
                mstore(0, v)
                return(0, 0x20)
            }
        }
    }
}