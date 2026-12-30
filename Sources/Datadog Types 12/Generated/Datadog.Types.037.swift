public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetCloneDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetCloneDataAttributesRequest
        public var id: String
        public let type: Datadog.LLMObsDatasetCloneDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetCloneDataAttributesRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetCloneDataAttributesRequest, id: String, type: Datadog.LLMObsDatasetCloneDataRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetCloneDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetCloneDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
