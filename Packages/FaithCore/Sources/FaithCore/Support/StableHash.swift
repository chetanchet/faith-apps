import Foundation

/// Deterministic FNV-1a 64-bit hash. Swift's `Hasher` is randomly seeded per
/// process, so it cannot be used for daily content rotation.
public enum StableHash {
    public static func fnv1a64(_ string: String) -> UInt64 {
        var hash: UInt64 = 1_469_598_103_934_665_603_7
        for byte in string.utf8 {
            hash ^= UInt64(byte)
            hash = hash &* 1_099_511_628_211
        }
        return hash
    }

    public static func index(for key: String, count: Int) -> Int {
        guard count > 0 else { return 0 }
        return Int(fnv1a64(key) % UInt64(count))
    }
}
