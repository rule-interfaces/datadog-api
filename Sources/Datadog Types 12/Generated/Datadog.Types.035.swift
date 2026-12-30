public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetDataAttributesRequest
        public let type: Datadog.LLMObsDatasetDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetDataAttributesRequest, type: Datadog.LLMObsDatasetDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
