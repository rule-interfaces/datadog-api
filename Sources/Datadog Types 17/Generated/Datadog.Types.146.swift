public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsExperimentDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsExperimentDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsExperimentDataAttributesResponse, id: String, type: Datadog.LLMObsExperimentDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
