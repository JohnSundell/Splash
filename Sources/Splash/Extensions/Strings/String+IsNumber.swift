/**
 *  Splash
 *  Copyright (c) John Sundell 2018
 *  MIT license - see LICENSE.md
 */

import Foundation

extension String {
    var isNumber: Bool {
        if Int(self) != nil {
            return true
        }

        return isRadixedIntegerLiteral
    }

    // Swift also supports hexadecimal (0x), octal (0o) and binary (0b)
    // integer literals, none of which are recognized by `Int.init(_:)`
    // when given their prefixed string representation.
    private var isRadixedIntegerLiteral: Bool {
        let characters = removing("_")

        guard characters.count > 2, characters.first == "0" else {
            return false
        }

        let digits = characters.dropFirst(2)

        guard !digits.isEmpty else {
            return false
        }

        switch characters[characters.index(after: characters.startIndex)] {
        case "x":
            return digits.allSatisfy { $0.isHexDigit }
        case "o":
            return digits.allSatisfy { ("0"..."7").contains($0) }
        case "b":
            return digits.allSatisfy { $0 == "0" || $0 == "1" }
        default:
            return false
        }
    }
}
