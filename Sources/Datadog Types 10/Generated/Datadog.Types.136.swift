public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.CreateDegradationRequestDataAttributesComponentsAffectedItems]
        public var status: Datadog.CreateDegradationRequestDataAttributes.Status
        public var title: String
        public var description: String?

        public init(
            componentsAffected: [Datadog.CreateDegradationRequestDataAttributesComponentsAffectedItems],
            status: Datadog.CreateDegradationRequestDataAttributes.Status,
            title: String,
            description: String? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.status = status
            self.title = title
            self.description = description
        }
    }
}

extension Datadog.CreateDegradationRequestDataAttributes.Status {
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

extension Datadog.CreateDegradationRequestDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
