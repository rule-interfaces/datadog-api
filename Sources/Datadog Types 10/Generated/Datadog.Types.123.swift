public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationsMeta: Hashable, Sendable, JSON.Coded {
        public var generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recommendationVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var stale: Bool
        public var totals: Datadog.ClusterAutoscalingRecommendationTotals

        public init(
            generatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recommendationVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            stale: Bool,
            totals: Datadog.ClusterAutoscalingRecommendationTotals
        ) {
            self.generatedAt = generatedAt
            self.recommendationVersion = recommendationVersion
            self.stale = stale
            self.totals = totals
        }
    }
}
