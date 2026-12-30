public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAzureOpenAIMetadata: Hashable, Sendable, JSON.Coded {
        public var deploymentId: String?
        public var modelVersion: String?
        public var resourceName: String?

        public init(deploymentId: String? = nil, modelVersion: String? = nil, resourceName: String? = nil) {
            self.deploymentId = deploymentId
            self.modelVersion = modelVersion
            self.resourceName = resourceName
        }
    }
}
