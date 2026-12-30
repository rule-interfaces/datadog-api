public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var onMatch: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorAction
        public var pattern: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorPattern
        public var scope: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScope
        public var keywordOptions: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorKeywordOptions?
        public var tags: [String]?

        public init(
            name: String,
            onMatch: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorAction,
            pattern: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorPattern,
            scope: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorScope,
            keywordOptions: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorKeywordOptions? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.onMatch = onMatch
            self.pattern = pattern
            self.scope = scope
            self.keywordOptions = keywordOptions
            self.tags = tags
        }
    }
}
