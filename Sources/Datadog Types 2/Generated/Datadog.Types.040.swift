public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryFetchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var queryId: String

        public init(queryId: String) {
            self.queryId = queryId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryResponseMeta: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64
        public var requestId: String

        public init(elapsed: Int64, requestId: String) {
            self.elapsed = elapsed
            self.requestId = requestId
        }
    }
}
