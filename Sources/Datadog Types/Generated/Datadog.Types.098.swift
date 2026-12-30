public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionAttributesUpdate: Hashable, Sendable, JSON.Coded {
        public var externalSecretsManager: Datadog.ActionConnectionAWSSecretsManager?
        public var integration: Datadog.ActionConnectionIntegrationUpdate?
        public var name: String?
        public var tags: [String]?

        public init(
            externalSecretsManager: Datadog.ActionConnectionAWSSecretsManager? = nil,
            integration: Datadog.ActionConnectionIntegrationUpdate? = nil,
            name: String? = nil,
            tags: [String]? = nil
        ) {
            self.externalSecretsManager = externalSecretsManager
            self.integration = integration
            self.name = name
            self.tags = tags
        }
    }
}
