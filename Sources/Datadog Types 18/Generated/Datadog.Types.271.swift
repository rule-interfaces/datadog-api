public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSensitiveDataScannerProcessorAction: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSensitiveDataScannerProcessorActionRedact(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact)
        indirect case observabilityPipelineSensitiveDataScannerProcessorActionHash(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash)
        indirect case observabilityPipelineSensitiveDataScannerProcessorActionPartialRedact(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorAction {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("redact") {
                    return .observabilityPipelineSensitiveDataScannerProcessorActionRedact(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("partial_redact") {
                    return .observabilityPipelineSensitiveDataScannerProcessorActionPartialRedact(
                        try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact.coder.parse(json: json)
                    )
                }
                if json.isObject && json["action"] == .string("hash") {
                    return .observabilityPipelineSensitiveDataScannerProcessorActionHash(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSensitiveDataScannerProcessorActionRedact(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionRedact.coder.json(value)
                case .observabilityPipelineSensitiveDataScannerProcessorActionHash(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionHash.coder.json(value)

                case .observabilityPipelineSensitiveDataScannerProcessorActionPartialRedact(let value):
                    try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedact.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
