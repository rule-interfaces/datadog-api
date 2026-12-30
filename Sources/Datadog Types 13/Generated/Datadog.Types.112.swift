public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.PatchDegradationRequestDataAttributesComponentsAffectedItems]?
        public var description: String?
        public var status: Datadog.PatchDegradationRequestDataAttributes.Status?
        public var title: String?

        public init(
            componentsAffected: [Datadog.PatchDegradationRequestDataAttributesComponentsAffectedItems]? = nil,
            description: String? = nil,
            status: Datadog.PatchDegradationRequestDataAttributes.Status? = nil,
            title: String? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.description = description
            self.status = status
            self.title = title
        }
    }
}

extension Datadog.PatchDegradationRequestDataAttributes.Status {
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

extension Datadog.PatchDegradationRequestDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
