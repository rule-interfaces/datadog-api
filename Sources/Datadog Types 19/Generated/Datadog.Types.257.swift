public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum TimelineCellContent: Hashable, Sendable, JSON.Coded {
        indirect case timelineCellContentComment(Datadog.TimelineCellContentComment)
        indirect case timelineCellContentCaseCreated(Datadog.TimelineCellContentCaseCreated)
        indirect case timelineCellContentLifecycle(Datadog.TimelineCellContentLifecycle)
        indirect case timelineCellContentAttributeUpdate(Datadog.TimelineCellContentAttributeUpdate)
        indirect case timelineCellContentCustomAttributeUpdate(Datadog.TimelineCellContentCustomAttributeUpdate)
        case other(JSON)
    }
}

extension Datadog.TimelineCellContent {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["field", "value"]) { return .timelineCellContentLifecycle(try Datadog.TimelineCellContentLifecycle.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["message"]) { return .timelineCellContentComment(try Datadog.TimelineCellContentComment.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["case_key"]) { return .timelineCellContentCaseCreated(try Datadog.TimelineCellContentCaseCreated.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["attributes"]) { return .timelineCellContentAttributeUpdate(try Datadog.TimelineCellContentAttributeUpdate.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["display_name"]) {
                    return .timelineCellContentCustomAttributeUpdate(try Datadog.TimelineCellContentCustomAttributeUpdate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .timelineCellContentComment(let value): try Datadog.TimelineCellContentComment.coder.json(value)
                case .timelineCellContentCaseCreated(let value): try Datadog.TimelineCellContentCaseCreated.coder.json(value)
                case .timelineCellContentLifecycle(let value): try Datadog.TimelineCellContentLifecycle.coder.json(value)
                case .timelineCellContentAttributeUpdate(let value): try Datadog.TimelineCellContentAttributeUpdate.coder.json(value)
                case .timelineCellContentCustomAttributeUpdate(let value): try Datadog.TimelineCellContentCustomAttributeUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
