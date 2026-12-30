public import Datadog_Types_1
public import Datadog_Types_14
public import JSON

extension Datadog {
    public enum SharedDashboardInvitesData: Hashable, Sendable, JSON.Coded {
        indirect case sharedDashboardInvitesDataObject(Datadog.SharedDashboardInvitesDataObject)
        indirect case list([Datadog.SharedDashboardInvitesDataObject])
        case other(JSON)
    }
}

extension Datadog.SharedDashboardInvitesData {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("public_dashboard_invitation") {
                    return .sharedDashboardInvitesDataObject(try Datadog.SharedDashboardInvitesDataObject.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Datadog.SharedDashboardInvitesDataObject.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedDashboardInvitesDataObject(let value): try Datadog.SharedDashboardInvitesDataObject.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.SharedDashboardInvitesDataObject.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
