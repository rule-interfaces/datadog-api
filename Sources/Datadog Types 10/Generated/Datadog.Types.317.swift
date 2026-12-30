public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CustomDestinationResponseHttpDestinationAuth: Hashable, Sendable, JSON.Coded {
        indirect case customDestinationResponseHttpDestinationAuthBasic(Datadog.CustomDestinationResponseHttpDestinationAuthBasic)
        indirect case customDestinationResponseHttpDestinationAuthCustomHeader(Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader)
        case other(JSON)
    }
}

extension Datadog.CustomDestinationResponseHttpDestinationAuth {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom_header") {
                    return .customDestinationResponseHttpDestinationAuthCustomHeader(try Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("basic") {
                    return .customDestinationResponseHttpDestinationAuthBasic(try Datadog.CustomDestinationResponseHttpDestinationAuthBasic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customDestinationResponseHttpDestinationAuthBasic(let value): try Datadog.CustomDestinationResponseHttpDestinationAuthBasic.coder.json(value)
                case .customDestinationResponseHttpDestinationAuthCustomHeader(let value): try Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
