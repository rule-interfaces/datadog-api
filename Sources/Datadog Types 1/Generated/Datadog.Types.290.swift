public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewFilterMatch: Hashable, Sendable, JSON.Coded {
        public var matchCount: Int64
        public var pattern: String

        public init(matchCount: Int64, pattern: String) {
            self.matchCount = matchCount
            self.pattern = pattern
        }
    }
}
