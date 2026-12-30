public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricCollectionV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var isGuardrail: Bool?
        public var metricCount: Int64?
        public var metrics: [Datadog.ExperimentsMetricCollectionV2DTODataAttributesMetricsItems]?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            isGuardrail: Bool? = nil,
            metricCount: Int64? = nil,
            metrics: [Datadog.ExperimentsMetricCollectionV2DTODataAttributesMetricsItems]? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.isGuardrail = isGuardrail
            self.metricCount = metricCount
            self.metrics = metrics
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}
