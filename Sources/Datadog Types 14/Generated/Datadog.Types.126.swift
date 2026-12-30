public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var page: Datadog.SecurityMonitoringSignalsListResponseMetaPage?
        public var requestId: String?
        public var status: String?

        public init(elapsed: Int64? = nil, page: Datadog.SecurityMonitoringSignalsListResponseMetaPage? = nil, requestId: String? = nil, status: String? = nil) {
            self.elapsed = elapsed
            self.page = page
            self.requestId = requestId
            self.status = status
        }
    }
}
