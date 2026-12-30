import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonitorConfigPolicyResponseData.TypeValue.monitorConfigPolicy)
        public let type: Datadog.MonitorConfigPolicyResponseData.TypeValue
        public var attributes: Datadog.MonitorConfigPolicyAttributeResponse?
        public var id: String?

        public init(attributes: Datadog.MonitorConfigPolicyAttributeResponse? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorConfigPolicy
        }

        private init(type: Datadog.MonitorConfigPolicyResponseData.TypeValue, attributes: Datadog.MonitorConfigPolicyAttributeResponse?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonitorConfigPolicyResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorConfigPolicyResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorConfigPolicy = "monitor-config-policy"
    }
}
