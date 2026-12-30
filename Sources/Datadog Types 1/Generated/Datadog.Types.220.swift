public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var deploymentId: String
        public var modelVersion: String
        public var resourceId: String

        public init(deploymentId: String, modelVersion: String, resourceId: String) {
            self.deploymentId = deploymentId
            self.modelVersion = modelVersion
            self.resourceId = resourceId
        }
    }
}
