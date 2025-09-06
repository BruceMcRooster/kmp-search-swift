import Testing
@testable import KMPSearchKit

@Test(arguments: [
    (pattern: "abc", text: "abcbcacca", expectedResults: [0]),
    ("pot", "potato chipotle", [0, 10]),
    ("ca", "caricature", [0, 4])
])
func atBeginning(_ input: (pattern: String, text: String, expectedResults: [Int])) {
    let results = kmpSearch(for: Array(input.pattern.utf8), in: Array(input.text.utf8))

    #expect(input.expectedResults.count == results.count)

    for (index, result) in results.enumerated() {
        let searchResultIndex: String.Index = input.text.utf8
            .index(input.text.utf8.startIndex, offsetBy: result)
            .samePosition(in: input.text)!

        let expectedResultIndex: String.Index = input.text
            .index(input.text.startIndex, offsetBy: input.expectedResults[index])

        #expect(searchResultIndex == expectedResultIndex)
    }
}

@Test func repeating() {
    let repeatedString = Array(repeating: "beans", count: 10).joined(separator: "")
    let results = kmpSearch(for: Array("beans".utf8), in: Array(repeatedString.utf8))

    #expect(results.count == 10)
    #expect(results == Array(stride(from: 0, to: 50, by: 5)))
}

@Test func unicode_go_brr() {
    let myString = "👍bë🇺🇸✅,👍🇺m🇸œp👍"

    let results = kmpSearch(for: Array("👍".utf8), in: Array(myString.utf8))

    #expect(results.count == 3)

    let mappedResults = results.map {
        let pos = myString.utf8
            .index(myString.utf8.startIndex, offsetBy: $0)
            .samePosition(in: myString)
        #expect(pos != nil)
        return pos ?? myString.startIndex // It'll fail later
    }

    #expect(mappedResults == [
        myString.startIndex,
        myString.index(myString.startIndex, offsetBy: 6),
        myString.index(myString.startIndex, offsetBy: 12),
    ])
}
