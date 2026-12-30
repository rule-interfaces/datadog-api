public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageAsIncludedAttributesComponentsItems: Hashable, Sendable, JSON.Coded {
        public var components: [Datadog.StatusPageAsIncludedAttributesComponentsItemsComponentsItems]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var position: Int64?
        public var status: Datadog.StatusPageAsIncludedAttributesComponentsItems.Status?
        public var type: Datadog.StatusPageAsIncludedAttributesComponentsItems.TypeValue?

        public init(
            components: [Datadog.StatusPageAsIncludedAttributesComponentsItemsComponentsItems]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            position: Int64? = nil,
            status: Datadog.StatusPageAsIncludedAttributesComponentsItems.Status? = nil,
            type: Datadog.StatusPageAsIncludedAttributesComponentsItems.TypeValue? = nil
        ) {
            self.components = components
            self.id = id
            self.name = name
            self.position = position
            self.status = status
            self.type = type
        }
    }
}

extension Datadog.StatusPageAsIncludedAttributesComponentsItems.Status {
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

extension Datadog.StatusPageAsIncludedAttributesComponentsItems.TypeValue {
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

extension Datadog.StatusPageAsIncludedAttributesComponentsItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degraded
        case partialOutage
        case majorOutage
        case maintenance
        case other(String)
    }
}

extension Datadog.StatusPageAsIncludedAttributesComponentsItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case component
        case group
        case other(String)
    }
}
