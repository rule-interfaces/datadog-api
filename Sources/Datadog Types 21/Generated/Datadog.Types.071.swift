public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonitorUserTemplateResponseData]?

        public init(data: [Datadog.MonitorUserTemplateResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateResponseData?

        public init(data: Datadog.MonitorUserTemplateResponseData? = nil) {
            self.data = data
        }
    }
}
