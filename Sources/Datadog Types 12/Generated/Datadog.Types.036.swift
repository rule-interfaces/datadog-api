public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetUpdateDataAttributesRequest
        public let type: Datadog.LLMObsDatasetUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetUpdateDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetUpdateDataAttributesRequest, type: Datadog.LLMObsDatasetUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
