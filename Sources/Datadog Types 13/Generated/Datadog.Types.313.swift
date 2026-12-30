public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineQuotaProcessorOverride: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.ObservabilityPipelineFieldValue]
        public var limit: Datadog.ObservabilityPipelineQuotaProcessorLimit

        public init(fields: [Datadog.ObservabilityPipelineFieldValue], limit: Datadog.ObservabilityPipelineQuotaProcessorLimit) {
            self.fields = fields
            self.limit = limit
        }
    }
}
