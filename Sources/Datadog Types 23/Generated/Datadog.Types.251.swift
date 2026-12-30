public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum StatusPagesComponentArrayIncluded: Hashable, Sendable, JSON.Coded {
        indirect case statusPagesUser(Datadog.StatusPagesUser)
        indirect case statusPageAsIncluded(Datadog.StatusPageAsIncluded)
        indirect case statusPagesComponentGroup(Datadog.StatusPagesComponentGroup)
        case other(JSON)
    }
}

extension Datadog.StatusPagesComponentArrayIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .statusPagesUser(try Datadog.StatusPagesUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("status_pages") { return .statusPageAsIncluded(try Datadog.StatusPageAsIncluded.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("components") { return .statusPagesComponentGroup(try Datadog.StatusPagesComponentGroup.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .statusPagesUser(let value): try Datadog.StatusPagesUser.coder.json(value)
                case .statusPageAsIncluded(let value): try Datadog.StatusPageAsIncluded.coder.json(value)
                case .statusPagesComponentGroup(let value): try Datadog.StatusPagesComponentGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
