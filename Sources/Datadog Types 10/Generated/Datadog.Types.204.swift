public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems.Status
        public var componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]?

        public init(
            description: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems.Status,
            componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]? = nil
        ) {
            self.description = description
            self.startedAt = startedAt
            self.status = status
            self.componentsAffected = componentsAffected
        }
    }
}

extension Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
