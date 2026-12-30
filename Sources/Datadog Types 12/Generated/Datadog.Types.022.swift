public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentUpdateDataAttributesRequest
        public let type: Datadog.LLMObsExperimentUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentUpdateDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsExperimentUpdateDataAttributesRequest, type: Datadog.LLMObsExperimentUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
