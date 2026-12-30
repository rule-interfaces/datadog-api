public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGetBrowserTestLatestResultsResponse: Hashable, Sendable, JSON.Coded {
        public var lastTimestampFetched: Int64?
        public var results: [Datadog.SyntheticsBrowserTestResultShort]?

        public init(lastTimestampFetched: Int64? = nil, results: [Datadog.SyntheticsBrowserTestResultShort]? = nil) {
            self.lastTimestampFetched = lastTimestampFetched
            self.results = results
        }
    }
}
