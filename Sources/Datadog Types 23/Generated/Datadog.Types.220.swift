public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEventsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var metrics: [Datadog.LLMObsExperimentMetric]?
        public var spans: [Datadog.LLMObsExperimentSpan]?

        public init(metrics: [Datadog.LLMObsExperimentMetric]? = nil, spans: [Datadog.LLMObsExperimentSpan]? = nil) {
            self.metrics = metrics
            self.spans = spans
        }
    }
}
