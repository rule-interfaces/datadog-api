public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationsDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotationsDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationsDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .annotations
        }

        private init(attributes: Datadog.LLMObsAnnotationsDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotationsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotations
    }
}
