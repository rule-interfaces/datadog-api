public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOReportStatusGetResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SLOReportStatusGetResponseAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.SLOReportStatusGetResponseAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
