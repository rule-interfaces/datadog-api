public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2UpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetConfigPolicyV2UpdateAttributes
        public let type: Datadog.FleetConfigPolicyV2UpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.FleetConfigPolicyV2UpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .configPolicy
        }

        private init(attributes: Datadog.FleetConfigPolicyV2UpdateAttributes, type: Datadog.FleetConfigPolicyV2UpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.FleetConfigPolicyV2UpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetConfigPolicyV2UpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configPolicy = "config_policy"
    }
}
