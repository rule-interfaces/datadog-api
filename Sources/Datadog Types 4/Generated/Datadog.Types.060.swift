public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteDatasetRecordsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var recordIds: [String]

        public init(recordIds: [String]) {
            self.recordIds = recordIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var metadata: JSON?

        public init(name: String, description: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.description = description
            self.metadata = metadata
        }
    }
}
