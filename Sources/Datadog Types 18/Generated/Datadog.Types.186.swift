public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceDataAttributes: Hashable, Sendable, JSON.Coded {
        public var canceledDescription: String?
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedDescription: String?
        public var componentsAffected: [Datadog.MaintenanceDataAttributesComponentsAffectedItems]?
        public var inProgressDescription: String?
        public var isBackfilled: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scheduledDescription: String?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Datadog.MaintenanceDataAttributes.Status?
        public var title: String?
        public var updates: [Datadog.MaintenanceDataAttributesUpdatesItems]?

        public init(
            canceledDescription: String? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedDescription: String? = nil,
            componentsAffected: [Datadog.MaintenanceDataAttributesComponentsAffectedItems]? = nil,
            inProgressDescription: String? = nil,
            isBackfilled: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledDescription: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Datadog.MaintenanceDataAttributes.Status? = nil,
            title: String? = nil,
            updates: [Datadog.MaintenanceDataAttributesUpdatesItems]? = nil
        ) {
            self.canceledDescription = canceledDescription
            self.completedDate = completedDate
            self.completedDescription = completedDescription
            self.componentsAffected = componentsAffected
            self.inProgressDescription = inProgressDescription
            self.isBackfilled = isBackfilled
            self.modifiedAt = modifiedAt
            self.publishedDate = publishedDate
            self.scheduledDescription = scheduledDescription
            self.startDate = startDate
            self.status = status
            self.title = title
            self.updates = updates
        }
    }
}

extension Datadog.MaintenanceDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.MaintenanceDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case inProgress
        case completed
        case other(String)
    }
}
