public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2CreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetConfigPolicyV2CreateAttributes
        public let type: Datadog.FleetConfigPolicyV2CreateData.TypeValue

        public init(attributes: Datadog.FleetConfigPolicyV2CreateAttributes) {
            self.attributes = attributes
            self.type = .configPolicy
        }

        private init(attributes: Datadog.FleetConfigPolicyV2CreateAttributes, type: Datadog.FleetConfigPolicyV2CreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FleetConfigPolicyV2CreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetConfigPolicyV2CreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configPolicy = "config_policy"
    }
}
