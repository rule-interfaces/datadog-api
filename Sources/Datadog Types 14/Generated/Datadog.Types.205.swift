public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentDataAttributes: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.StatusPagesComponentDataAttributes.TypeValue
        public var components: [Datadog.StatusPagesComponentDataAttributesComponentsItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var position: Int64?
        public var status: Datadog.StatusPagesComponentDataAttributes.Status?

        public init(
            type: Datadog.StatusPagesComponentDataAttributes.TypeValue,
            components: [Datadog.StatusPagesComponentDataAttributesComponentsItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            position: Int64? = nil,
            status: Datadog.StatusPagesComponentDataAttributes.Status? = nil
        ) {
            self.type = type
            self.components = components
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.name = name
            self.position = position
            self.status = status
        }
    }
}

extension Datadog.StatusPagesComponentDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "degraded": .degraded
            case "partial_outage": .partialOutage
            case "major_outage": .majorOutage
            case "maintenance": .maintenance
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
        case .maintenance: "maintenance"
        case .other(let value): value
        }
    }
}

extension Datadog.StatusPagesComponentDataAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "component": .component
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .component: "component"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Datadog.StatusPagesComponentDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degraded
        case partialOutage
        case majorOutage
        case maintenance
        case other(String)
    }
}

extension Datadog.StatusPagesComponentDataAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case component
        case group
        case other(String)
    }
}
