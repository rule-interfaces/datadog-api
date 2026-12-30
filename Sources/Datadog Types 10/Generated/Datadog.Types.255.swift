public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationDataAttributesUpdatesItems: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.DegradationDataAttributesUpdatesItemsComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: String?
        public var deletedByUserUuid: String?
        public var description: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModifiedByUserUuid: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Datadog.DegradationDataAttributesUpdatesItems.Status?

        public init(
            componentsAffected: [Datadog.DegradationDataAttributesUpdatesItemsComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: String? = nil,
            deletedByUserUuid: String? = nil,
            description: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModifiedByUserUuid: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Datadog.DegradationDataAttributesUpdatesItems.Status? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.deletedByUserUuid = deletedByUserUuid
            self.description = description
            self.id = id
            self.lastModifiedByUserUuid = lastModifiedByUserUuid
            self.modifiedAt = modifiedAt
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Datadog.DegradationDataAttributesUpdatesItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investigating": .investigating
            case "identified": .identified
            case "monitoring": .monitoring
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investigating: "investigating"
        case .identified: "identified"
        case .monitoring: "monitoring"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Datadog.DegradationDataAttributesUpdatesItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
