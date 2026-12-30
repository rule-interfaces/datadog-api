public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CustomDestinationHttpDestinationAuth: Hashable, Sendable, JSON.Coded {
        indirect case customDestinationHttpDestinationAuthBasic(Datadog.CustomDestinationHttpDestinationAuthBasic)
        indirect case customDestinationHttpDestinationAuthCustomHeader(Datadog.CustomDestinationHttpDestinationAuthCustomHeader)
        case other(JSON)
    }
}

extension Datadog.CustomDestinationHttpDestinationAuth {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("basic") {
                    return .customDestinationHttpDestinationAuthBasic(try Datadog.CustomDestinationHttpDestinationAuthBasic.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_header") {
                    return .customDestinationHttpDestinationAuthCustomHeader(try Datadog.CustomDestinationHttpDestinationAuthCustomHeader.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customDestinationHttpDestinationAuthBasic(let value): try Datadog.CustomDestinationHttpDestinationAuthBasic.coder.json(value)
                case .customDestinationHttpDestinationAuthCustomHeader(let value): try Datadog.CustomDestinationHttpDestinationAuthCustomHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
