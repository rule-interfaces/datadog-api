public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOHistoryResponseData?
        public var errors: [Datadog.SLOHistoryResponseError]?

        public init(data: Datadog.SLOHistoryResponseData? = nil, errors: [Datadog.SLOHistoryResponseError]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
