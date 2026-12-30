public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerIncludedKeywordConfiguration: Hashable, Sendable, JSON.Coded {
        public var characterCount: Int64
        public var keywords: [String]
        public var useRecommendedKeywords: Bool?

        public init(characterCount: Int64, keywords: [String], useRecommendedKeywords: Bool? = nil) {
            self.characterCount = characterCount
            self.keywords = keywords
            self.useRecommendedKeywords = useRecommendedKeywords
        }
    }
}
