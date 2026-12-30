import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityMonitoringRuleHealthAttributes: Hashable, Sendable, JSON.Coded {
        @Named("fieldPresence")
        public var fieldPresence: [Datadog.SecurityMonitoringRuleHealthFieldPresence]
        @Named("lastEvaluatedAt")
        public var lastEvaluatedAt: Int64
        @Named("ruleCompatibleVersion")
        public var ruleCompatibleVersion: Int64
        @Named("ruleId")
        public var ruleId: String
        public var status: Datadog.SecurityMonitoringRuleHealthAttributes.Status
        @Named("actionNote")
        public var actionNote: String?

        public init(
            fieldPresence: [Datadog.SecurityMonitoringRuleHealthFieldPresence],
            lastEvaluatedAt: Int64,
            ruleCompatibleVersion: Int64,
            ruleId: String,
            status: Datadog.SecurityMonitoringRuleHealthAttributes.Status,
            actionNote: String? = nil
        ) {
            self.fieldPresence = fieldPresence
            self.lastEvaluatedAt = lastEvaluatedAt
            self.ruleCompatibleVersion = ruleCompatibleVersion
            self.ruleId = ruleId
            self.status = status
            self.actionNote = actionNote
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthAttributes.Status {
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

extension Datadog.SecurityMonitoringRuleHealthAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unsupported
        case monitoring
        case needsAttention
        case muted
        case ack
        case other(String)
    }
}
