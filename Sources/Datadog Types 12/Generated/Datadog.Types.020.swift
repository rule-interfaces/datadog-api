public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteExperimentsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteExperimentsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteExperimentsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteExperimentsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsDeleteExperimentsDataAttributesRequest, type: Datadog.LLMObsDeleteExperimentsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteExperimentsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteExperimentsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
