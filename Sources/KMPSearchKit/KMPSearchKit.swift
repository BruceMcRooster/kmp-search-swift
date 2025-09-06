public func kmpSearch(for pattern: [Unicode.UTF8.CodeUnit], in text: [Unicode.UTF8.CodeUnit]) -> [Int] {
    precondition(!pattern.isEmpty)

    let lps = generateLPS(for: pattern)

    var result = [Int]()
    var patternAlong = 0
    var textAlong = 0

    while textAlong < text.count {
        if text[textAlong] == pattern[patternAlong] {
            patternAlong += 1
            textAlong += 1
        } else {
            patternAlong = lps[patternAlong]

            if patternAlong == 0 { textAlong += 1 }
        }

        if patternAlong >= pattern.count {
            assert(patternAlong <= textAlong)
            // Both were incrememented by 1 together, so this is fine
            result.append(textAlong - patternAlong) 
            patternAlong = 0
        }
    }

    return result
}

/// This table stores, for a substring 0...i, the length of 
/// the longest prefix that is also a suffix.
func generateLPS(for pattern: [Unicode.UTF8.CodeUnit]) -> [Int] {
    var result = [Int]()
    result.reserveCapacity(pattern.count)

    for codeUnit in pattern {
        guard !result.isEmpty else {
            result.append(0)
            continue
        }

        let currLength = result.last!

        if codeUnit == pattern[currLength] { 
            result.append(currLength + 1)
        } else {
            if currLength == 0 { 
                result.append(0)
            } else {
                result.append(findSmallerPrefixLength(for: codeUnit, prefixLength: currLength))
            }
        }

    }

    return result

    func findSmallerPrefixLength(for codeUnit: Unicode.UTF8.CodeUnit, prefixLength: Int) -> Int {
        var currLength = prefixLength

        while currLength > 0 && codeUnit != pattern[currLength] {
            assert(currLength <= result.count) // TODO: Prove tighter bound

            // Look up the matching prefix of the earlier possible part of the string
            currLength = result[currLength - 1] 
        }

        return currLength + (codeUnit == pattern[currLength] ? 1 : 0)
    }
}
