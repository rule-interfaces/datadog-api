public import Datadog_Types_1
public import Datadog_Types_6
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloReportCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SloReportCreateRequestAttributes

        public init(attributes: Datadog.SloReportCreateRequestAttributes) {
            self.attributes = attributes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOReportPostResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOReportPostResponseData?

        public init(data: Datadog.SLOReportPostResponseData? = nil) {
            self.data = data
        }
    }
}
