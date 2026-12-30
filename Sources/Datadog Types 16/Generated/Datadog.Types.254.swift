public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var lastRevision: Datadog.CustomRuleRevisionInput?
        public var revisions: [Datadog.CustomRuleRevisionInput]?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            lastRevision: Datadog.CustomRuleRevisionInput? = nil,
            revisions: [Datadog.CustomRuleRevisionInput]? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.lastRevision = lastRevision
            self.revisions = revisions
        }
    }
}
