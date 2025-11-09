import Foundation
import FoundationModels

@available(macOS 26.0, *)
@main
struct AFM {
    static func main() async {
        do {
            // Get input
            let prompt = getInput()

            guard !prompt.isEmpty else {
                fputs("Error: No input provided.\n", stderr)
                fputs("Usage: echo 'prompt' | afm\n", stderr)
                fputs("       afm 'prompt'\n", stderr)
                exit(1)
            }

            // Check model availability
            let model = SystemLanguageModel.default
            guard case .available = model.availability else {
                fputs("Error: Apple Intelligence model not available.\n", stderr)
                switch model.availability {
                case .unavailable(.appleIntelligenceNotEnabled):
                    fputs("Apple Intelligence is not enabled.\n", stderr)
                case .unavailable(.deviceNotEligible):
                    fputs("Device is not eligible.\n", stderr)
                case .unavailable(.modelNotReady):
                    fputs("Model is downloading.\n", stderr)
                default:
                    break
                }
                exit(1)
            }

            // Create session and get response
            let session = LanguageModelSession()
            let shouldStream = !CommandLine.arguments.contains("--no-stream")

            if shouldStream {
                let stream = session.streamResponse(to: prompt)
                var previousLength = 0
                for try await chunk in stream {
                    let content = chunk.content
                    if content.count > previousLength {
                        let newContent = content.dropFirst(previousLength)
                        print(newContent, terminator: "")
                        fflush(stdout)
                        previousLength = content.count
                    }
                }
                print()
            } else {
                let response = try await session.respond(to: prompt)
                print(response.content)
            }

        } catch {
            fputs("Error: \(error.localizedDescription)\n", stderr)
            exit(1)
        }
    }

    static func getInput() -> String {
        let args = CommandLine.arguments.dropFirst().filter { !$0.hasPrefix("--") }

        if !args.isEmpty {
            return args.joined(separator: " ")
        }

        var input = ""
        while let line = readLine(strippingNewline: false) {
            input += line
        }
        return input.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
