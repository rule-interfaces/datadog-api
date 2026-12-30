public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetBatchUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetBatchUpdateDataAttributesRequest
        public var id: String
        public let type: Datadog.LLMObsDatasetBatchUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetBatchUpdateDataAttributesRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetBatchUpdateDataAttributesRequest, id: String, type: Datadog.LLMObsDatasetBatchUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetBatchUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetBatchUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
