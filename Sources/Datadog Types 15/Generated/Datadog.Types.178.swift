public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceAttributes: Hashable, Sendable, JSON.Coded {
        public var isTruncated: Bool
        public var spans: [Datadog.APMTraceSpan]

        public init(isTruncated: Bool, spans: [Datadog.APMTraceSpan]) {
            self.isTruncated = isTruncated
            self.spans = spans
        }
    }
}
