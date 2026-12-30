public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledDegradationRequestDataAttributesUpdatesItems: Hashable, Sendable, JSON.Coded {
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems.Status
        public var componentsAffected: [Datadog.CreateDegradationRequestDataAttributesComponentsAffectedItems]?
        public var description: String?

        public init(
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems.Status,
            componentsAffected: [Datadog.CreateDegradationRequestDataAttributesComponentsAffectedItems]? = nil,
            description: String? = nil
        ) {
            self.startedAt = startedAt
            self.status = status
            self.componentsAffected = componentsAffected
            self.description = description
        }
    }
}

extension Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems.Status {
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

extension Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
