public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSocketSourceFraming: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSocketSourceFramingNewlineDelimited(Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited)
        indirect case observabilityPipelineSocketSourceFramingBytes(Datadog.ObservabilityPipelineSocketSourceFramingBytes)
        indirect case observabilityPipelineSocketSourceFramingCharacterDelimited(Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited)
        indirect case observabilityPipelineSocketSourceFramingOctetCounting(Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting)
        indirect case observabilityPipelineSocketSourceFramingChunkedGelf(Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFraming {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("character_delimited") {
                    return .observabilityPipelineSocketSourceFramingCharacterDelimited(try Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("newline_delimited") {
                    return .observabilityPipelineSocketSourceFramingNewlineDelimited(try Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("bytes") {
                    return .observabilityPipelineSocketSourceFramingBytes(try Datadog.ObservabilityPipelineSocketSourceFramingBytes.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("octet_counting") {
                    return .observabilityPipelineSocketSourceFramingOctetCounting(try Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("chunked_gelf") {
                    return .observabilityPipelineSocketSourceFramingChunkedGelf(try Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSocketSourceFramingNewlineDelimited(let value): try Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited.coder.json(value)
                case .observabilityPipelineSocketSourceFramingBytes(let value): try Datadog.ObservabilityPipelineSocketSourceFramingBytes.coder.json(value)
                case .observabilityPipelineSocketSourceFramingCharacterDelimited(let value): try Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited.coder.json(value)
                case .observabilityPipelineSocketSourceFramingOctetCounting(let value): try Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting.coder.json(value)
                case .observabilityPipelineSocketSourceFramingChunkedGelf(let value): try Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
