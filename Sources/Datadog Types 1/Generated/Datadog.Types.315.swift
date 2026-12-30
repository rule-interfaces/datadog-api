public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CVSS: Hashable, Sendable, JSON.Coded {
        public var score: Double
        public var severity: Datadog.CVSS.Severity
        public var vector: String

        public init(score: Double, severity: Datadog.CVSS.Severity, vector: String) {
            self.score = score
            self.severity = severity
            self.vector = vector
        }
    }
}

extension Datadog.CVSS.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Unknown": .unknown
            case "None": .none
            case "Low": .low
            case "Medium": .medium
            case "High": .high
            case "Critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "Unknown"
        case .none: "None"
        case .low: "Low"
        case .medium: "Medium"
        case .high: "High"
        case .critical: "Critical"
        case .other(let value): value
        }
    }
}

extension Datadog.CVSS {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
