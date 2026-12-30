public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEventsV2DataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var spans: [Datadog.LLMObsExperimentSpanWithEvals]
        public var summaryMetrics: [Datadog.LLMObsExperimentEvalMetricEvent]

        public init(spans: [Datadog.LLMObsExperimentSpanWithEvals], summaryMetrics: [Datadog.LLMObsExperimentEvalMetricEvent]) {
            self.spans = spans
            self.summaryMetrics = summaryMetrics
        }
    }
}
