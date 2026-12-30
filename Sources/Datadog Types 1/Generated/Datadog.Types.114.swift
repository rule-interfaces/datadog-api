public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleStatusResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var processingStatus: String

        public init(processingStatus: String) {
            self.processingStatus = processingStatus
        }
    }
}
