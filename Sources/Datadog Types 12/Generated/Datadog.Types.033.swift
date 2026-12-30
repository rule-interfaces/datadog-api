public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteDatasetsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteDatasetsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteDatasetsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteDatasetsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDeleteDatasetsDataAttributesRequest, type: Datadog.LLMObsDeleteDatasetsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteDatasetsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteDatasetsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
