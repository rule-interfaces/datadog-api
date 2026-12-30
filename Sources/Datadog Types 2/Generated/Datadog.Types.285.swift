public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStatusPageRequestDataAttributesComponentsItemsComponentsItems: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var position: Int64?
        public var status: Datadog.CreateStatusPageRequestDataAttributesComponentsItemsComponentsItems.Status?
        public var type: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            position: Int64? = nil,
            status: Datadog.CreateStatusPageRequestDataAttributesComponentsItemsComponentsItems.Status? = nil,
            type: String? = nil
        ) {
            self.id = id
            self.name = name
            self.position = position
            self.status = status
            self.type = type
        }
    }
}

extension Datadog.CreateStatusPageRequestDataAttributesComponentsItemsComponentsItems.Status {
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

extension Datadog.CreateStatusPageRequestDataAttributesComponentsItemsComponentsItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degraded
        case partialOutage
        case majorOutage
        case maintenance
        case other(String)
    }
}
