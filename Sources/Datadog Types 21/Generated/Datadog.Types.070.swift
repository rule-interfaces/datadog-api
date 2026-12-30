public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyEditData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorConfigPolicyAttributeEditRequest
        public var id: String
        public let type: Datadog.MonitorConfigPolicyEditData.TypeValue

        public init(attributes: Datadog.MonitorConfigPolicyAttributeEditRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorConfigPolicy
        }

        private init(attributes: Datadog.MonitorConfigPolicyAttributeEditRequest, id: String, type: Datadog.MonitorConfigPolicyEditData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MonitorConfigPolicyEditData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorConfigPolicyEditData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorConfigPolicy = "monitor-config-policy"
    }
}
