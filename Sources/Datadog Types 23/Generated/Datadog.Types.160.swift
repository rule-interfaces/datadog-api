public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestLatestResultsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsTestResultSummaryData]?
        public var included: [Datadog.SyntheticsTestResultIncludedItem]?

        public init(data: [Datadog.SyntheticsTestResultSummaryData]? = nil, included: [Datadog.SyntheticsTestResultIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
