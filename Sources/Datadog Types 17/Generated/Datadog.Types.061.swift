public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSimpleSearchDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentationSimpleSearchDataAttributesRequest
        public let type: Datadog.LLMObsExperimentationSimpleSearchDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentationSimpleSearchDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experimentation
        }

        private init(attributes: Datadog.LLMObsExperimentationSimpleSearchDataAttributesRequest, type: Datadog.LLMObsExperimentationSimpleSearchDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentationSimpleSearchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentationSimpleSearchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentation
    }
}
