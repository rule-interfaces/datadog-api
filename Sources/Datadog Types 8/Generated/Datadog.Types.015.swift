public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesGetRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var repositoryId: String

        public init(repositoryId: String) {
            self.repositoryId = repositoryId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationGetServiceSettingsRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var repositoryId: String
        public var serviceName: String
        public var env: String?

        public init(repositoryId: String, serviceName: String, env: String? = nil) {
            self.repositoryId = repositoryId
            self.serviceName = serviceName
            self.env = env
        }
    }
}
