public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewDDName: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var name: String

        public init(filtered: Bool, name: String) {
            self.filtered = filtered
            self.name = name
        }
    }
}
