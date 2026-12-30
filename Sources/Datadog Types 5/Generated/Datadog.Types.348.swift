public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorLibraryPatternOptions: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var useRecommendedKeywords: Bool?

        public init(id: String, description: String? = nil, useRecommendedKeywords: Bool? = nil) {
            self.id = id
            self.description = description
            self.useRecommendedKeywords = useRecommendedKeywords
        }
    }
}
