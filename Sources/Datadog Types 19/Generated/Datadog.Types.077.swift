public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOReportStatusGetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOReportStatusGetResponseData?

        public init(data: Datadog.SLOReportStatusGetResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRepositoryInfoResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceRepositoryInfoResponseData

        public init(data: Datadog.ServiceRepositoryInfoResponseData) {
            self.data = data
        }
    }
}
