public import Datadog_Types_1
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum TeamHierarchyMembersPage: Hashable, Sendable, JSON.Coded {
        indirect case teamHierarchyMembersOffsetPage(Datadog.TeamHierarchyMembersOffsetPage)
        indirect case teamHierarchyMembersNumberPage(Datadog.TeamHierarchyMembersNumberPage)
        case other(JSON)
    }
}

extension Datadog.TeamHierarchyMembersPage {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("offset_limit") { return .teamHierarchyMembersOffsetPage(try Datadog.TeamHierarchyMembersOffsetPage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number_size") { return .teamHierarchyMembersNumberPage(try Datadog.TeamHierarchyMembersNumberPage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamHierarchyMembersOffsetPage(let value): try Datadog.TeamHierarchyMembersOffsetPage.coder.json(value)
                case .teamHierarchyMembersNumberPage(let value): try Datadog.TeamHierarchyMembersNumberPage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
