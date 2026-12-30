public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetCloneDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRestoreVersionDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var datasetVersion: Int32

        public init(datasetVersion: Int32) {
            self.datasetVersion = datasetVersion
        }
    }
}
