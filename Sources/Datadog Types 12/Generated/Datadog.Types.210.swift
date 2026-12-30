public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum MonitorConfigPolicyPolicyCreateRequest: Hashable, Sendable, JSON.Coded {
        indirect case monitorConfigPolicyTagPolicyCreateRequest(Datadog.MonitorConfigPolicyTagPolicyCreateRequest)
        indirect case monitorConfigPolicyDowntimePolicyCreateRequest(Datadog.MonitorConfigPolicyDowntimePolicyCreateRequest)
        case other(JSON)
    }
}

extension Datadog.MonitorConfigPolicyPolicyCreateRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["tag_key", "tag_key_required", "valid_tag_values"]) {
                    return .monitorConfigPolicyTagPolicyCreateRequest(try Datadog.MonitorConfigPolicyTagPolicyCreateRequest.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["max_duration_ms"]) {
                    return .monitorConfigPolicyDowntimePolicyCreateRequest(try Datadog.MonitorConfigPolicyDowntimePolicyCreateRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorConfigPolicyTagPolicyCreateRequest(let value): try Datadog.MonitorConfigPolicyTagPolicyCreateRequest.coder.json(value)
                case .monitorConfigPolicyDowntimePolicyCreateRequest(let value): try Datadog.MonitorConfigPolicyDowntimePolicyCreateRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
