public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionAttributes: Hashable, Sendable, JSON.Coded {
        public var integration: Datadog.ActionConnectionIntegration
        public var name: String
        public var externalSecretsManager: Datadog.ActionConnectionAWSSecretsManager?
        public var tags: [String]?

        public init(integration: Datadog.ActionConnectionIntegration, name: String, externalSecretsManager: Datadog.ActionConnectionAWSSecretsManager? = nil, tags: [String]? = nil) {
            self.integration = integration
            self.name = name
            self.externalSecretsManager = externalSecretsManager
            self.tags = tags
        }
    }
}
