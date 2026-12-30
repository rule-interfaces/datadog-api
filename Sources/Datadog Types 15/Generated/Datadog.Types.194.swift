public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum AIGuardMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Datadog.AIGuardContentPart])
        case other(JSON)
    }
}

extension Datadog.AIGuardMessageContent {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Datadog.AIGuardContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.AIGuardContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
