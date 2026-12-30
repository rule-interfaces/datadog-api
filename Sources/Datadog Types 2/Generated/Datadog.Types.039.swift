public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListItemResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.DashboardListItemResponse.TypeValue

        public init(id: String, type: Datadog.DashboardListItemResponse.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DashboardListItemResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_timeboard": .customTimeboard
            case "custom_screenboard": .customScreenboard
            case "integration_screenboard": .integrationScreenboard
            case "integration_timeboard": .integrationTimeboard
            case "host_timeboard": .hostTimeboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customTimeboard: "custom_timeboard"
        case .customScreenboard: "custom_screenboard"
        case .integrationScreenboard: "integration_screenboard"
        case .integrationTimeboard: "integration_timeboard"
        case .hostTimeboard: "host_timeboard"
        case .other(let value): value
        }
    }
}

extension Datadog.DashboardListItemResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customTimeboard
        case customScreenboard
        case integrationScreenboard
        case integrationTimeboard
        case hostTimeboard
        case other(String)
    }
}
