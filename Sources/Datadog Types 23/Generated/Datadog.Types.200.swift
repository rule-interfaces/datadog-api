public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_20
public import JSON

extension Datadog {
    public enum IncidentResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case incidentUserData(Datadog.IncidentUserData)
        indirect case attachmentData(Datadog.AttachmentData)
        case other(JSON)
    }
}

extension Datadog.IncidentResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("incident_attachments") { return .attachmentData(try Datadog.AttachmentData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .incidentUserData(try Datadog.IncidentUserData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .incidentUserData(let value): try Datadog.IncidentUserData.coder.json(value)
                case .attachmentData(let value): try Datadog.AttachmentData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
