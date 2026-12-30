public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsProjectDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsProjectDataAttributesRequest
        public let type: Datadog.LLMObsProjectDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsProjectDataAttributesRequest) {
            self.attributes = attributes
            self.type = .projects
        }

        private init(attributes: Datadog.LLMObsProjectDataAttributesRequest, type: Datadog.LLMObsProjectDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsProjectDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsProjectDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
