public import Datadog_Types_1
public import Datadog_Types_15
public import JSON

extension Datadog {
    public enum TeamHierarchyMemberIncluded: Hashable, Sendable, JSON.Coded {
        indirect case teamHierarchyMemberUser(Datadog.TeamHierarchyMemberUser)
        indirect case teamHierarchyMemberTeam(Datadog.TeamHierarchyMemberTeam)
        case other(JSON)
    }
}

extension Datadog.TeamHierarchyMemberIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .teamHierarchyMemberUser(try Datadog.TeamHierarchyMemberUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("teams") { return .teamHierarchyMemberTeam(try Datadog.TeamHierarchyMemberTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamHierarchyMemberUser(let value): try Datadog.TeamHierarchyMemberUser.coder.json(value)
                case .teamHierarchyMemberTeam(let value): try Datadog.TeamHierarchyMemberTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
