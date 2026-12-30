public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON

extension Datadog {
    public enum DegradationUpdateIncluded: Hashable, Sendable, JSON.Coded {
        indirect case statusPagesUser(Datadog.StatusPagesUser)
        indirect case degradation(Datadog.Degradation)
        indirect case statusPageAsIncluded(Datadog.StatusPageAsIncluded)
        case other(JSON)
    }
}

extension Datadog.DegradationUpdateIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .statusPagesUser(try Datadog.StatusPagesUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("status_pages") { return .statusPageAsIncluded(try Datadog.StatusPageAsIncluded.coder.parse(json: json)) }
                if json.isObject { return .degradation(try Datadog.Degradation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .statusPagesUser(let value): try Datadog.StatusPagesUser.coder.json(value)
                case .degradation(let value): try Datadog.Degradation.coder.json(value)
                case .statusPageAsIncluded(let value): try Datadog.StatusPageAsIncluded.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
