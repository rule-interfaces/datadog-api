public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEventsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentEventsDataAttributesRequest
        public let type: Datadog.LLMObsExperimentEventsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentEventsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsExperimentEventsDataAttributesRequest, type: Datadog.LLMObsExperimentEventsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentEventsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentEventsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
