public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSIntegrationIamPermissionsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]

        public init(permissions: [String]) {
            self.permissions = permissions
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsServicesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var logsServices: [String]

        public init(logsServices: [String]) {
            self.logsServices = logsServices
        }
    }
}
