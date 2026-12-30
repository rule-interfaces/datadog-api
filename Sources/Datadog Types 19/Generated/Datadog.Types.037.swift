public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionPolicy: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RestrictionPolicyAttributes
        public var id: String
        public let type: Datadog.RestrictionPolicy.TypeValue

        public init(attributes: Datadog.RestrictionPolicyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .restrictionPolicy
        }

        private init(attributes: Datadog.RestrictionPolicyAttributes, id: String, type: Datadog.RestrictionPolicy.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RestrictionPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RestrictionPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictionPolicy = "restriction_policy"
    }
}
