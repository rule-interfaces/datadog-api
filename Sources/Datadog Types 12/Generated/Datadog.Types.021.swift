public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentDataAttributesRequest
        public let type: Datadog.LLMObsExperimentDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsExperimentDataAttributesRequest, type: Datadog.LLMObsExperimentDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
