public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetConfigPolicyV2Attributes
        public var id: String
        public let type: Datadog.FleetConfigPolicyV2.TypeValue

        public init(attributes: Datadog.FleetConfigPolicyV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .configPolicy
        }

        private init(attributes: Datadog.FleetConfigPolicyV2Attributes, id: String, type: Datadog.FleetConfigPolicyV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetConfigPolicyV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetConfigPolicyV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configPolicy = "config_policy"
    }
}
