public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.DegradationUpdateDataAttributesComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Datadog.DegradationUpdateDataAttributes.Status?

        public init(
            componentsAffected: [Datadog.DegradationUpdateDataAttributesComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Datadog.DegradationUpdateDataAttributes.Status? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.description = description
            self.modifiedAt = modifiedAt
            self.startedAt = startedAt
            self.status = status
        }
    }
}

extension Datadog.DegradationUpdateDataAttributes.Status {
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

extension Datadog.DegradationUpdateDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
