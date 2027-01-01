public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagStalenessDetails: Hashable, Sendable, JSON.Coded {
        public var codeReferences: [Datadog.FeatureFlagStalenessCodeReference]?
        public var dismissedBy: String?
        public var id: String?
        public var recommendedActions: [Datadog.FeatureFlagStalenessRecommendedAction]?
        public var skipStateCheckUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var staleReason: String?
        public var stalenessStatus: String?

        public init(
            codeReferences: [Datadog.FeatureFlagStalenessCodeReference]? = nil,
            dismissedBy: String? = nil,
            id: String? = nil,
            recommendedActions: [Datadog.FeatureFlagStalenessRecommendedAction]? = nil,
            skipStateCheckUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            staleReason: String? = nil,
            stalenessStatus: String? = nil
        ) {
            self.codeReferences = codeReferences
            self.dismissedBy = dismissedBy
            self.id = id
            self.recommendedActions = recommendedActions
            self.skipStateCheckUntil = skipStateCheckUntil
            self.staleReason = staleReason
            self.stalenessStatus = stalenessStatus
        }
    }
}
