public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var key: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var owner: String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: String
        public var description: String?
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entityScope: String?
        public var guidance: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            key: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            owner: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: String,
            description: String? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entityScope: String? = nil,
            guidance: String? = nil
        ) {
            self.createdAt = createdAt
            self.key = key
            self.modifiedAt = modifiedAt
            self.name = name
            self.owner = owner
            self.startDate = startDate
            self.status = status
            self.description = description
            self.dueDate = dueDate
            self.entityScope = entityScope
            self.guidance = guidance
        }
    }
}
