public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSocketDestinationFraming: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSocketDestinationFramingNewlineDelimited(Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited)
        indirect case observabilityPipelineSocketDestinationFramingBytes(Datadog.ObservabilityPipelineSocketDestinationFramingBytes)
        indirect case observabilityPipelineSocketDestinationFramingCharacterDelimited(Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSocketDestinationFraming {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("character_delimited") {
                    return .observabilityPipelineSocketDestinationFramingCharacterDelimited(try Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("newline_delimited") {
                    return .observabilityPipelineSocketDestinationFramingNewlineDelimited(try Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("bytes") {
                    return .observabilityPipelineSocketDestinationFramingBytes(try Datadog.ObservabilityPipelineSocketDestinationFramingBytes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSocketDestinationFramingNewlineDelimited(let value): try Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited.coder.json(value)
                case .observabilityPipelineSocketDestinationFramingBytes(let value): try Datadog.ObservabilityPipelineSocketDestinationFramingBytes.coder.json(value)
                case .observabilityPipelineSocketDestinationFramingCharacterDelimited(let value): try Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
