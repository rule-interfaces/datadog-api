public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchSavedFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var targetingRules: [Datadog.SavedFilterTargetingRuleRequest]?

        public init(
            description: String? = nil,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            targetingRules: [Datadog.SavedFilterTargetingRuleRequest]? = nil
        ) {
            self.description = description
            self.lastUpdatedAt = lastUpdatedAt
            self.name = name
            self.targetingRules = targetingRules
        }
    }
}
