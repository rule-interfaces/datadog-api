public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum TriggerAttributes: Hashable, Sendable, JSON.Coded {
        indirect case monitorAlertTrigger(Datadog.MonitorAlertTrigger)
        indirect case generalInvestigationTrigger(Datadog.GeneralInvestigationTrigger)
        case other(JSON)
    }
}

extension Datadog.TriggerAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("monitor_alert_trigger") { return .monitorAlertTrigger(try Datadog.MonitorAlertTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("general_investigation") { return .generalInvestigationTrigger(try Datadog.GeneralInvestigationTrigger.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorAlertTrigger(let value): try Datadog.MonitorAlertTrigger.coder.json(value)
                case .generalInvestigationTrigger(let value): try Datadog.GeneralInvestigationTrigger.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
