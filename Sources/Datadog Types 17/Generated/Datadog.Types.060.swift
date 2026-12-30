public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSearchDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentationSearchDataAttributesRequest
        public let type: Datadog.LLMObsExperimentationSearchDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentationSearchDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experimentation
        }

        private init(attributes: Datadog.LLMObsExperimentationSearchDataAttributesRequest, type: Datadog.LLMObsExperimentationSearchDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentationSearchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentationSearchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentation
    }
}
