public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var ownerId: String
        public var ruleIds: [String]
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entityScope: String?
        public var guidance: String?
        public var status: Datadog.CreateCampaignRequestAttributes.Status?

        public init(
            key: String,
            name: String,
            ownerId: String,
            ruleIds: [String],
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entityScope: String? = nil,
            guidance: String? = nil,
            status: Datadog.CreateCampaignRequestAttributes.Status? = nil
        ) {
            self.key = key
            self.name = name
            self.ownerId = ownerId
            self.ruleIds = ruleIds
            self.startDate = startDate
            self.description = description
            self.dueDate = dueDate
            self.entityScope = entityScope
            self.guidance = guidance
            self.status = status
        }
    }
}

extension Datadog.CreateCampaignRequestAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "not_started": .notStarted
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .notStarted: "not_started"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateCampaignRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case notStarted
        case completed
        case other(String)
    }
}
