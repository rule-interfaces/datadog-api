import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityMonitoringRuleHealthSummaryAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ruleCompatibleVersion")
        public var ruleCompatibleVersion: Int64
        @Named("ruleId")
        public var ruleId: String
        public var status: Datadog.SecurityMonitoringRuleHealthSummaryAttributes.Status
        @Named("actionNote")
        public var actionNote: String?

        public init(ruleCompatibleVersion: Int64, ruleId: String, status: Datadog.SecurityMonitoringRuleHealthSummaryAttributes.Status, actionNote: String? = nil) {
            self.ruleCompatibleVersion = ruleCompatibleVersion
            self.ruleId = ruleId
            self.status = status
            self.actionNote = actionNote
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthSummaryAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSUPPORTED": .unsupported
            case "MONITORING": .monitoring
            case "NEEDS_ATTENTION": .needsAttention
            case "MUTED": .muted
            case "ACK": .ack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unsupported: "UNSUPPORTED"
        case .monitoring: "MONITORING"
        case .needsAttention: "NEEDS_ATTENTION"
        case .muted: "MUTED"
        case .ack: "ACK"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthSummaryAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unsupported
        case monitoring
        case needsAttention
        case muted
        case ack
        case other(String)
    }
}
