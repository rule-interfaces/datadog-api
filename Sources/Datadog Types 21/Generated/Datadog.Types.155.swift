public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsExperimentationAnalyticsDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .experimentation
        }

        private init(attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesResponse, id: String, type: Datadog.LLMObsExperimentationAnalyticsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentationAnalyticsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentationAnalyticsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentation
    }
}
