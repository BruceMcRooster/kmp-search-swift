// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
import KMPSearchKit

@main
struct KMPSearch {
    static func main() {
        let pattern = CommandLine.arguments[1]

        var input = ""
        
        if CommandLine.arguments.count > 2 {
            let url = URL(filePath: CommandLine.arguments[2])

            guard let inputFile = try? String(contentsOf: url, encoding: .utf8) else {
                print("Could not open file: \"\(url.absoluteString)\"")
                exit(1)
            }

            input = inputFile
        } else {
            while let line = readLine() {
                input += line
            }
        }

        let patternUTF8 = Array(pattern.utf8)
        let inputUTF8 = Array(input.utf8)
        let startDate = Date.now
        let positions = kmpSearch(for: patternUTF8, in: inputUTF8)
        let endDate = Date.now

        print("Done searching (took \(endDate.timeIntervalSince(startDate)) seconds). Found \(positions.count) matches:")

        for position in positions {
            let startIndex = input.utf8
                .index(input.utf8.startIndex, offsetBy: position)
                .samePosition(in: input)!

            let endIndex = input
                .index(startIndex, offsetBy: pattern.count)

            print(
                input[input.index(startIndex, offsetBy: -20)..<startIndex],
                "\u{001b}[1m",
                input[startIndex..<endIndex],
                "\u{001b}[0m",
                input[endIndex..<input.index(endIndex, offsetBy: 20)],
                separator: ""
            )
        }

    }
}
