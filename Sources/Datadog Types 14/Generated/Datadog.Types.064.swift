public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOBulkDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOBulkDeleteResponseData?
        public var errors: [Datadog.SLOBulkDeleteError]?

        public init(data: Datadog.SLOBulkDeleteResponseData? = nil, errors: [Datadog.SLOBulkDeleteError]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
