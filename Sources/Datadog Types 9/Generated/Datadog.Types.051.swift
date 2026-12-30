public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsAsyncResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Datadog.AWSLogsAsyncError]?
        public var status: String?

        public init(errors: [Datadog.AWSLogsAsyncError]? = nil, status: String? = nil) {
            self.errors = errors
            self.status = status
        }
    }
}
