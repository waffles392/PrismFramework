import Foundation

#if os(Windows)
    import WinSDK
#elseif canImport(Darwin)
    import Darwin
#else
    import Glibc
#endif

/// formats fatal engine errors and writes them to stderr.
///
/// the output looks like `error:` / `cause:` lines — plain text when stderr
/// isn't a terminal, with ANSI colour when it is.
package enum ErrorOutput {
    private static let reset = "\u{001B}[0m"
    private static let errorColor = "\u{001B}[1;31m"
    private static let messageColor = "\u{001B}[1m"
    private static let causeColor = "\u{001B}[2m"

    /// writes the error to stderr and exits. never returns.
    package static func fatal(_ message: String, cause: String? = nil) -> Never {
        write(render(message, cause: cause, color: stderrIsTerminal))
        exit(1)
    }

    /// same as `fatal(_:cause:)` but takes an `Error` and pulls out its description.
    package static func fatal(_ message: String, error: Error) -> Never {
        fatal(message, cause: describe(error))
    }

    /// builds the formatted string without printing it. pass `color: false` for
    /// plain text, `color: true` to get ANSI escape codes.
    package static func render(_ message: String, cause: String? = nil, color: Bool) -> String {
        var lines = [paint("error", errorColor, color) + ": " + paint(message, messageColor, color)]

        if let cause { lines.append("  " + paint("cause:", causeColor, color) + " " + cause) }

        return lines.joined(separator: "\n") + "\n"
    }

    private static func describe(_ error: Error) -> String {
        if let localized = error as? LocalizedError, let description = localized.errorDescription {
            return description
        }
        return String(describing: error)
    }

    private static func paint(_ text: String, _ color: String, _ enabled: Bool) -> String {
        enabled ? color + text + reset : text
    }

    private static func write(_ text: String) { FileHandle.standardError.write(Data(text.utf8)) }

    private static var stderrIsTerminal: Bool {
        #if os(Windows)
            let handle = GetStdHandle(STD_ERROR_HANDLE)
            var mode: DWORD = 0
            guard GetConsoleMode(handle, &mode) else { return false }

            if mode & ENABLE_VIRTUAL_TERMINAL_PROCESSING == 0 {
                guard SetConsoleMode(handle, mode | ENABLE_VIRTUAL_TERMINAL_PROCESSING) else {
                    return false
                }
            }
            return true
        #else
            return isatty(STDERR_FILENO) != 0
        #endif
    }
}
