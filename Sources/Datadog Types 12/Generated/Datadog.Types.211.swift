public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum MonitorConfigPolicyPolicy: Hashable, Sendable, JSON.Coded {
        indirect case monitorConfigPolicyTagPolicy(Datadog.MonitorConfigPolicyTagPolicy)
        indirect case monitorConfigPolicyDowntimePolicy(Datadog.MonitorConfigPolicyDowntimePolicy)
        case other(JSON)
    }
}

extension Datadog.MonitorConfigPolicyPolicy {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["max_duration_ms"]) { return .monitorConfigPolicyDowntimePolicy(try Datadog.MonitorConfigPolicyDowntimePolicy.coder.parse(json: json)) }
                if json.isObject { return .monitorConfigPolicyTagPolicy(try Datadog.MonitorConfigPolicyTagPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorConfigPolicyTagPolicy(let value): try Datadog.MonitorConfigPolicyTagPolicy.coder.json(value)
                case .monitorConfigPolicyDowntimePolicy(let value): try Datadog.MonitorConfigPolicyDowntimePolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
