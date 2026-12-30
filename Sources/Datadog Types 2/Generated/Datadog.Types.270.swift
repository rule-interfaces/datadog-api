public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDatePerSeverityItem: Hashable, Sendable, JSON.Coded {
        public var dueInDays: Int64
        public var severity: Datadog.DueDatePerSeverityItem.Severity

        public init(dueInDays: Int64, severity: Datadog.DueDatePerSeverityItem.Severity) {
            self.dueInDays = dueInDays
            self.severity = severity
        }
    }
}

extension Datadog.DueDatePerSeverityItem.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            case "none": .none
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .none: "none"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.DueDatePerSeverityItem {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case none
        case unknown
        case other(String)
    }
}
