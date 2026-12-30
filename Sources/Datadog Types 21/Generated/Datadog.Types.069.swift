public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorConfigPolicyAttributeCreateRequest
        public let type: Datadog.MonitorConfigPolicyCreateData.TypeValue

        public init(attributes: Datadog.MonitorConfigPolicyAttributeCreateRequest) {
            self.attributes = attributes
            self.type = .monitorConfigPolicy
        }

        private init(attributes: Datadog.MonitorConfigPolicyAttributeCreateRequest, type: Datadog.MonitorConfigPolicyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MonitorConfigPolicyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorConfigPolicyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorConfigPolicy = "monitor-config-policy"
    }
}
