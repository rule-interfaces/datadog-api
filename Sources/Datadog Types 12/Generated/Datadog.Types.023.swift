public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsIntegrationAccount: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var accountName: String
        public var id: String
        public var integration: String
        public var accountRegion: String?
        public var azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata?
        public var vertexAiMetadata: Datadog.LLMObsVertexAIMetadata?

        public init(
            accountId: String,
            accountName: String,
            id: String,
            integration: String,
            accountRegion: String? = nil,
            azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata? = nil,
            vertexAiMetadata: Datadog.LLMObsVertexAIMetadata? = nil
        ) {
            self.accountId = accountId
            self.accountName = accountName
            self.id = id
            self.integration = integration
            self.accountRegion = accountRegion
            self.azureOpenaiMetadata = azureOpenaiMetadata
            self.vertexAiMetadata = vertexAiMetadata
        }
    }
}
