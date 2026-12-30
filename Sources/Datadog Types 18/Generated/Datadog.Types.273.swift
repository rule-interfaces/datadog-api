public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSensitiveDataScannerProcessorScope: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSensitiveDataScannerProcessorScopeInclude(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude)
        indirect case observabilityPipelineSensitiveDataScannerProcessorScopeExclude(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude)
        indirect case observabilityPipelineSensitiveDataScannerProcessorScopeAll(Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScope {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["target"] == .string("include") {
                    return .observabilityPipelineSensitiveDataScannerProcessorScopeInclude(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("exclude") {
                    return .observabilityPipelineSensitiveDataScannerProcessorScopeExclude(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("all") {
                    return .observabilityPipelineSensitiveDataScannerProcessorScopeAll(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSensitiveDataScannerProcessorScopeInclude(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeInclude.coder.json(value)
                case .observabilityPipelineSensitiveDataScannerProcessorScopeExclude(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeExclude.coder.json(value)
                case .observabilityPipelineSensitiveDataScannerProcessorScopeAll(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScopeAll.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
