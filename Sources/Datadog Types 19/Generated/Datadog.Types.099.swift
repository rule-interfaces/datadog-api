import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1LogsListResponse: Hashable, Sendable, JSON.Coded {
        public var logs: [Datadog.V1Log]?
        @Named("nextLogId")
        public var nextLogId: String?
        @Named("requestId")
        public var requestId: String?
        public var status: String?

        public init(logs: [Datadog.V1Log]? = nil, nextLogId: String? = nil, requestId: String? = nil, status: String? = nil) {
            self.logs = logs
            self.nextLogId = nextLogId
            self.requestId = requestId
            self.status = status
        }
    }
}
