public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsDatasetDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsDatasetDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetDataAttributesResponse, id: String, type: Datadog.LLMObsDatasetDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
