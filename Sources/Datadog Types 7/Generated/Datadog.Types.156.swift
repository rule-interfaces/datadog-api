public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerSuppressions: Hashable, Sendable, JSON.Coded {
        public var endsWith: [String]?
        public var exactMatch: [String]?
        public var startsWith: [String]?
        public var useRecommendedSuppressions: Bool?

        public init(endsWith: [String]? = nil, exactMatch: [String]? = nil, startsWith: [String]? = nil, useRecommendedSuppressions: Bool? = nil) {
            self.endsWith = endsWith
            self.exactMatch = exactMatch
            self.startsWith = startsWith
            self.useRecommendedSuppressions = useRecommendedSuppressions
        }
    }
}
