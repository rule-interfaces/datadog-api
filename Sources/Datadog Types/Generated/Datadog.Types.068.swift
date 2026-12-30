public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsTestResultData?
        public var included: [Datadog.SyntheticsTestResultIncludedItem]?

        @inline(never)
        public init(data: Datadog.SyntheticsTestResultData? = nil, included: [Datadog.SyntheticsTestResultIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
