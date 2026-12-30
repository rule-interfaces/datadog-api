public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyAttributeResponse: Hashable, Sendable, JSON.Coded {
        public var policy: Datadog.MonitorConfigPolicyPolicy?
        public var policyType: Datadog.MonitorConfigPolicyAttributeResponse.PolicyType?

        public init(policy: Datadog.MonitorConfigPolicyPolicy? = nil, policyType: Datadog.MonitorConfigPolicyAttributeResponse.PolicyType? = nil) {
            self.policy = policy
            self.policyType = policyType
        }
    }
}

extension Datadog.MonitorConfigPolicyAttributeResponse.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tag": .tag
            case "downtime": .downtime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tag: "tag"
        case .downtime: "downtime"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorConfigPolicyAttributeResponse {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tag
        case downtime
        case other(String)
    }
}
