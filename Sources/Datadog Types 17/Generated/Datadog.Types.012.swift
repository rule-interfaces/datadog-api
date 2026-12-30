public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDataDeletionsResponseBody: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DataDeletionResponseItem]?
        public var meta: Datadog.DataDeletionResponseMeta?

        public init(data: [Datadog.DataDeletionResponseItem]? = nil, meta: Datadog.DataDeletionResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
