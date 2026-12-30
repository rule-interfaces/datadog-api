public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesRequestRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Datadog.RoutingRuleAction]?
        public var id: String?
        public var policyId: String?
        public var query: String?
        public var timeRestriction: Datadog.TimeRestrictions?
        public var transformations: [Datadog.RoutingRuleTransformation]?
        public var urgency: Datadog.TeamRoutingRulesRequestRule.Urgency?

        public init(
            actions: [Datadog.RoutingRuleAction]? = nil,
            id: String? = nil,
            policyId: String? = nil,
            query: String? = nil,
            timeRestriction: Datadog.TimeRestrictions? = nil,
            transformations: [Datadog.RoutingRuleTransformation]? = nil,
            urgency: Datadog.TeamRoutingRulesRequestRule.Urgency? = nil
        ) {
            self.actions = actions
            self.id = id
            self.policyId = policyId
            self.query = query
            self.timeRestriction = timeRestriction
            self.transformations = transformations
            self.urgency = urgency
        }
    }
}

extension Datadog.TeamRoutingRulesRequestRule.Urgency {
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

extension Datadog.TeamRoutingRulesRequestRule {
    public enum Urgency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case dynamic
        case other(String)
    }
}
