public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseAggregateResponseData

        public init(data: Datadog.CaseAggregateResponseData) {
            self.data = data
        }
    }
}
