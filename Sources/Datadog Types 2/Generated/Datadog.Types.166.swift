public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems.Status
        public var name: String?

        public init(id: String, status: Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems.Status, name: String? = nil) {
            self.id = id
            self.status = status
            self.name = name
        }
    }
}

extension Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "degraded": .degraded
            case "partial_outage": .partialOutage
            case "major_outage": .majorOutage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .degraded: "degraded"
        case .partialOutage: "partial_outage"
        case .majorOutage: "major_outage"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degraded
        case partialOutage
        case majorOutage
        case other(String)
    }
}
