public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsDeleteAnnotationsDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .annotations
        }

        private init(attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesResponse, id: String, type: Datadog.LLMObsDeleteAnnotationsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteAnnotationsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteAnnotationsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotations
    }
}
