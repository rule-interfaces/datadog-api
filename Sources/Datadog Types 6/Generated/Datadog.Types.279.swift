public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleRelationshipsPolicyData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RoutingRuleRelationshipsPolicyData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .policies
        }

        private init(id: String, type: Datadog.RoutingRuleRelationshipsPolicyData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleRelationshipsPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleRelationshipsPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policies
    }
}
