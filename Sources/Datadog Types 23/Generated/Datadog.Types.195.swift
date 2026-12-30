public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum IncidentNotificationRuleIncludedItems: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case incidentTypeObject(Datadog.IncidentTypeObject)
        indirect case incidentNotificationTemplateObject(Datadog.IncidentNotificationTemplateObject)
        case other(JSON)
    }
}

extension Datadog.IncidentNotificationRuleIncludedItems {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("incident_types") { return .incidentTypeObject(try Datadog.IncidentTypeObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("notification_templates") {
                    return .incidentNotificationTemplateObject(try Datadog.IncidentNotificationTemplateObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .incidentTypeObject(let value): try Datadog.IncidentTypeObject.coder.json(value)
                case .incidentNotificationTemplateObject(let value): try Datadog.IncidentNotificationTemplateObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
