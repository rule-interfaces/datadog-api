import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthFieldPresence: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        public var scope: String
        public var status: Datadog.SecurityMonitoringRuleHealthFieldPresence.Status
        @Named("fieldValue")
        public var fieldValue: String?
        public var gates: Datadog.SecurityMonitoringRuleHealthFieldGates?
        @Named("logCount")
        public var logCount: Int64?
        @Named("logCounts")
        public var logCounts: [Datadog.SecurityMonitoringRuleHealthLogCount]?
        @Named("presenceRate")
        public var presenceRate: Double?
        @Named("presenceRateChange")
        public var presenceRateChange: Double?

        public init(
            fieldName: String,
            scope: String,
            status: Datadog.SecurityMonitoringRuleHealthFieldPresence.Status,
            fieldValue: String? = nil,
            gates: Datadog.SecurityMonitoringRuleHealthFieldGates? = nil,
            logCount: Int64? = nil,
            logCounts: [Datadog.SecurityMonitoringRuleHealthLogCount]? = nil,
            presenceRate: Double? = nil,
            presenceRateChange: Double? = nil
        ) {
            self.fieldName = fieldName
            self.scope = scope
            self.status = status
            self.fieldValue = fieldValue
            self.gates = gates
            self.logCount = logCount
            self.logCounts = logCounts
            self.presenceRate = presenceRate
            self.presenceRateChange = presenceRateChange
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthFieldPresence.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONITORING": .monitoring
            case "DRIFTING": .drifting
            case "TRAILING_SILENCE": .trailingSilence
            case "NO_MATCHES": .noMatches
            case "UNSUPPORTED": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitoring: "MONITORING"
        case .drifting: "DRIFTING"
        case .trailingSilence: "TRAILING_SILENCE"
        case .noMatches: "NO_MATCHES"
        case .unsupported: "UNSUPPORTED"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthFieldPresence {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitoring
        case drifting
        case trailingSilence
        case noMatches
        case unsupported
        case other(String)
    }
}
