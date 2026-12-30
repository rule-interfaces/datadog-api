public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSIntegrationIamPermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSIntegrationIamPermissionsResponseData

        public init(data: Datadog.AWSIntegrationIamPermissionsResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsServicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSLogsServicesResponseData

        public init(data: Datadog.AWSLogsServicesResponseData) {
            self.data = data
        }
    }
}
