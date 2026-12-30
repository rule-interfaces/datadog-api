public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceNowTemplateData]

        public init(data: [Datadog.ServiceNowTemplateData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceNowTemplateData

        public init(data: Datadog.ServiceNowTemplateData) {
            self.data = data
        }
    }
}
