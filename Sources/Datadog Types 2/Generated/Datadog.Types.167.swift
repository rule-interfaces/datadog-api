public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationTemplateRequestDataAttributesUpdatesItems: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems.Status
        public var message: String?

        public init(status: Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems.Status, message: String? = nil) {
            self.status = status
            self.message = message
        }
    }
}

extension Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems.Status {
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

extension Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case resolved
        case other(String)
    }
}
