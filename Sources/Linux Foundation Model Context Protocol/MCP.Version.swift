public import IETF_RFC_8259

extension LinuxFoundation.ModelContextProtocol {
    public struct Version: RawRepresentable, Sendable, Hashable {
        public var rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinuxFoundation.ModelContextProtocol.Version {
    public var value: IETF.RFC.`8259`.Value {
        .string(self.rawValue)
    }
}

extension LinuxFoundation.ModelContextProtocol.Version: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinuxFoundation.ModelContextProtocol.Version {
    public static let all: [LinuxFoundation.ModelContextProtocol.Version] = ["2025-11-25", "2025-06-18", "2025-03-26", "2024-11-05"]
}

extension LinuxFoundation.ModelContextProtocol.Version: Comparable {
    /// Versions are `YYYY-MM-DD` dates, so the later date is the greater version.
    public static func < (lhs: LinuxFoundation.ModelContextProtocol.Version, rhs: LinuxFoundation.ModelContextProtocol.Version) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
