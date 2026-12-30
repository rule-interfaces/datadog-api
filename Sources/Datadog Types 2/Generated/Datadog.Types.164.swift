public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceRequestDataAttributesComponentsAffectedItems: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems.Status
        public var name: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems.Status, name: String? = nil) {
            self.id = id
            self.status = status
            self.name = name
        }
    }
}

extension Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "maintenance": .maintenance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .maintenance: "maintenance"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case maintenance
        case other(String)
    }
}
