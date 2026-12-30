public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleEscalationPolicyAction: Hashable, Sendable, JSON.Coded {
        public var policyId: String
        public let type: Datadog.RoutingRuleEscalationPolicyAction.TypeValue
        public var ackTimeoutMinutes: Int64?
        public var supportHours: Datadog.RoutingRuleEscalationPolicyActionSupportHours?
        public var urgency: Datadog.RoutingRuleEscalationPolicyAction.Urgency?

        public init(
            policyId: String,
            ackTimeoutMinutes: Int64? = nil,
            supportHours: Datadog.RoutingRuleEscalationPolicyActionSupportHours? = nil,
            urgency: Datadog.RoutingRuleEscalationPolicyAction.Urgency? = nil
        ) {
            self.policyId = policyId
            self.ackTimeoutMinutes = ackTimeoutMinutes
            self.supportHours = supportHours
            self.urgency = urgency
            self.type = .escalationPolicy
        }

        private init(
            policyId: String,
            type: Datadog.RoutingRuleEscalationPolicyAction.TypeValue,
            ackTimeoutMinutes: Int64?,
            supportHours: Datadog.RoutingRuleEscalationPolicyActionSupportHours?,
            urgency: Datadog.RoutingRuleEscalationPolicyAction.Urgency?
        ) {
            self.policyId = policyId
            self.type = type
            self.ackTimeoutMinutes = ackTimeoutMinutes
            self.supportHours = supportHours
            self.urgency = urgency
        }
    }
}

extension Datadog.RoutingRuleEscalationPolicyAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleEscalationPolicyAction.Urgency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            case "dynamic": .dynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .dynamic: "dynamic"
        case .other(let value): value
        }
    }
}

extension Datadog.RoutingRuleEscalationPolicyAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case escalationPolicy = "escalation_policy"
    }
}

extension Datadog.RoutingRuleEscalationPolicyAction {
    public enum Urgency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case dynamic
        case other(String)
    }
}
