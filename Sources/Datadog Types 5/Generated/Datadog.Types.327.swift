public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorKeywordOptions: Hashable, Sendable, JSON.Coded {
        public var keywords: [String]
        public var proximity: Int64

        public init(keywords: [String], proximity: Int64) {
            self.keywords = keywords
            self.proximity = proximity
        }
    }
}
