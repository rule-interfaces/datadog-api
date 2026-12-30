public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationSchemaResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudIntegrationSchemaResponseData

        public init(data: Datadog.CloudIntegrationSchemaResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomFrameworkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FrameworkHandleAndVersionResponseData

        public init(data: Datadog.FrameworkHandleAndVersionResponseData) {
            self.data = data
        }
    }
}
