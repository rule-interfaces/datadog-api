public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTriggerRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var configId: String

        public init(configId: String) {
            self.configId = configId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteDatasetsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var datasetIds: [String]

        public init(datasetIds: [String]) {
            self.datasetIds = datasetIds
        }
    }
}
