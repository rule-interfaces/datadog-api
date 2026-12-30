public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGetAPITestLatestResultsResponse: Hashable, Sendable, JSON.Coded {
        public var lastTimestampFetched: Int64?
        public var results: [Datadog.SyntheticsAPITestResultShort]?

        public init(lastTimestampFetched: Int64? = nil, results: [Datadog.SyntheticsAPITestResultShort]? = nil) {
            self.lastTimestampFetched = lastTimestampFetched
            self.results = results
        }
    }
}
