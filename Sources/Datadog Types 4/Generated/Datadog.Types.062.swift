public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetUpdateDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: JSON?
        public var name: String?

        public init(description: String? = nil, metadata: JSON? = nil, name: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.name = name
        }
    }
}
