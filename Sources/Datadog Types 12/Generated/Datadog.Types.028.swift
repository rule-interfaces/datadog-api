public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsProjectUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsProjectUpdateDataAttributesRequest
        public let type: Datadog.LLMObsProjectUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsProjectUpdateDataAttributesRequest) {
            self.attributes = attributes
            self.type = .projects
        }

        private init(attributes: Datadog.LLMObsProjectUpdateDataAttributesRequest, type: Datadog.LLMObsProjectUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsProjectUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsProjectUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
