public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceUpdateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var manualTransition: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Datadog.MaintenanceUpdateDataAttributes.Status?

        public init(
            componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            manualTransition: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Datadog.MaintenanceUpdateDataAttributes.Status? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.description = description
            self.manualTransition = manualTransition
            self.modifiedAt = modifiedAt
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Datadog.MaintenanceUpdateDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "in_progress": .inProgress
            case "completed": .completed
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Datadog.MaintenanceUpdateDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case inProgress
        case completed
        case canceled
        case other(String)
    }
}
