public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCampaignRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ownerId: String
        public var ruleIds: [String]
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: String
        public var description: String?
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entityScope: String?
        public var guidance: String?
        public var key: String?

        public init(
            name: String,
            ownerId: String,
            ruleIds: [String],
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: String,
            description: String? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entityScope: String? = nil,
            guidance: String? = nil,
            key: String? = nil
        ) {
            self.name = name
            self.ownerId = ownerId
            self.ruleIds = ruleIds
            self.startDate = startDate
            self.status = status
            self.description = description
            self.dueDate = dueDate
            self.entityScope = entityScope
            self.guidance = guidance
            self.key = key
        }
    }
}
