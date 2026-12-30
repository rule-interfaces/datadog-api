public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.DegradationDataAttributesComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var isBackfilled: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: Datadog.DegradationDataAttributesSource?
        public var status: Datadog.DegradationDataAttributes.Status?
        public var title: String?
        public var updates: [Datadog.DegradationDataAttributesUpdatesItems]?

        public init(
            componentsAffected: [Datadog.DegradationDataAttributesComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            isBackfilled: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: Datadog.DegradationDataAttributesSource? = nil,
            status: Datadog.DegradationDataAttributes.Status? = nil,
            title: String? = nil,
            updates: [Datadog.DegradationDataAttributesUpdatesItems]? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.description = description
            self.isBackfilled = isBackfilled
            self.modifiedAt = modifiedAt
            self.source = source
            self.status = status
            self.title = title
            self.updates = updates
        }
    }
}

extension Datadog.DegradationDataAttributes.Status {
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

extension Datadog.DegradationDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
