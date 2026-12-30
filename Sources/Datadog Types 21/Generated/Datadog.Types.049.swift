public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesRequest
        public let type: Datadog.LLMObsExperimentationAnalyticsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .experimentation
        }

        private init(attributes: Datadog.LLMObsExperimentationAnalyticsDataAttributesRequest, type: Datadog.LLMObsExperimentationAnalyticsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentationAnalyticsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentationAnalyticsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentation
    }
}
