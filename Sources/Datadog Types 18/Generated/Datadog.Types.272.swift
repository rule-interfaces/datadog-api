public import Datadog_Types_1
public import Datadog_Types_13
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSensitiveDataScannerProcessorPattern: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSensitiveDataScannerProcessorCustomPattern(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern)
        indirect case observabilityPipelineSensitiveDataScannerProcessorLibraryPattern(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorPattern {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") {
                    return .observabilityPipelineSensitiveDataScannerProcessorCustomPattern(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("library") {
                    return .observabilityPipelineSensitiveDataScannerProcessorLibraryPattern(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSensitiveDataScannerProcessorCustomPattern(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorCustomPattern.coder.json(value)
                case .observabilityPipelineSensitiveDataScannerProcessorLibraryPattern(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
