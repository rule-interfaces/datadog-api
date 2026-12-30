public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetMappingResponseData?

        public init(data: Datadog.GetMappingResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintReportResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PrintReportResponseData

        public init(data: Datadog.PrintReportResponseData) {
            self.data = data
        }
    }
}
