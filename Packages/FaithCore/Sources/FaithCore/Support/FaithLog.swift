import Foundation
#if canImport(os)
import os
#endif

enum FaithLog {
    static func error(_ message: String) {
        #if canImport(os)
        Logger(subsystem: "com.faithapps.core", category: "FaithCore").error("\(message, privacy: .public)")
        #else
        fputs("FaithCore error: \(message)\n", stderr)
        #endif
    }

    static func info(_ message: String) {
        #if canImport(os)
        Logger(subsystem: "com.faithapps.core", category: "FaithCore").info("\(message, privacy: .public)")
        #else
        fputs("FaithCore: \(message)\n", stderr)
        #endif
    }
}
