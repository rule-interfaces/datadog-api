public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsProjectDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsProjectDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsProjectDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsProjectDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .projects
        }

        private init(attributes: Datadog.LLMObsProjectDataAttributesResponse, id: String, type: Datadog.LLMObsProjectDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsProjectDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsProjectDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
