public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var canceledDescription: String?
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedDescription: String?
        public var componentsAffected: [Datadog.PatchMaintenanceRequestDataAttributesComponentsAffectedItems]?
        public var inProgressDescription: String?
        public var scheduledDescription: String?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Datadog.PatchMaintenanceRequestDataAttributes.Status?
        public var title: String?

        public init(
            canceledDescription: String? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedDescription: String? = nil,
            componentsAffected: [Datadog.PatchMaintenanceRequestDataAttributesComponentsAffectedItems]? = nil,
            inProgressDescription: String? = nil,
            scheduledDescription: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Datadog.PatchMaintenanceRequestDataAttributes.Status? = nil,
            title: String? = nil
        ) {
            self.canceledDescription = canceledDescription
            self.completedDate = completedDate
            self.completedDescription = completedDescription
            self.componentsAffected = componentsAffected
            self.inProgressDescription = inProgressDescription
            self.scheduledDescription = scheduledDescription
            self.startDate = startDate
            self.status = status
            self.title = title
        }
    }
}

extension Datadog.PatchMaintenanceRequestDataAttributes.Status {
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

extension Datadog.PatchMaintenanceRequestDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case inProgress
        case completed
        case other(String)
    }
}
