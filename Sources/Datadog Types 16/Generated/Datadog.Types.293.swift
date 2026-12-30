public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct CustomRulesetRuleEmbedded: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var id: String
        public var name: String
        public var lastRevision: Datadog.CustomRuleNullableRevisionEmbedded?
        public var revisions: [Datadog.CustomRuleRevisionEmbedded]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            id: String,
            name: String,
            lastRevision: Datadog.CustomRuleNullableRevisionEmbedded? = nil,
            revisions: [Datadog.CustomRuleRevisionEmbedded]? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.name = name
            self.lastRevision = lastRevision
            self.revisions = revisions
        }
    }
}
