public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var name: String
        public var lastRevision: Datadog.AiCustomRuleRevisionResponseAttributes?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdBy: String, name: String, lastRevision: Datadog.AiCustomRuleRevisionResponseAttributes? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.name = name
            self.lastRevision = lastRevision
        }
    }
}
