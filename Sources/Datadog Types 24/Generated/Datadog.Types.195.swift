public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEventsV2DataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentEventsV2DataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsExperimentEventsV2DataResponse.TypeValue

        public init(attributes: Datadog.LLMObsExperimentEventsV2DataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .experimentEvents
        }

        private init(attributes: Datadog.LLMObsExperimentEventsV2DataAttributesResponse, id: String, type: Datadog.LLMObsExperimentEventsV2DataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentEventsV2DataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentEventsV2DataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentEvents = "experiment_events"
    }
}
