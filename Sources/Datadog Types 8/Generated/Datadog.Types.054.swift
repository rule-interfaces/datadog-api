public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestOptionsMonitorOptions: Hashable, Sendable, JSON.Coded {
        public var escalationMessage: String?
        public var notificationPresetName: Datadog.SyntheticsTestOptionsMonitorOptions.NotificationPresetName?
        public var renotifyInterval: Int64?
        public var renotifyOccurrences: Int64?

        public init(
            escalationMessage: String? = nil,
            notificationPresetName: Datadog.SyntheticsTestOptionsMonitorOptions.NotificationPresetName? = nil,
            renotifyInterval: Int64? = nil,
            renotifyOccurrences: Int64? = nil
        ) {
            self.escalationMessage = escalationMessage
            self.notificationPresetName = notificationPresetName
            self.renotifyInterval = renotifyInterval
            self.renotifyOccurrences = renotifyOccurrences
        }
    }
}

extension Datadog.SyntheticsTestOptionsMonitorOptions.NotificationPresetName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show_all": .showAll
            case "hide_all": .hideAll
            case "hide_query": .hideQuery
            case "hide_handles": .hideHandles
            case "hide_query_and_handles": .hideQueryAndHandles
            case "show_only_snapshot": .showOnlySnapshot
            case "hide_handles_and_footer": .hideHandlesAndFooter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .showAll: "show_all"
        case .hideAll: "hide_all"
        case .hideQuery: "hide_query"
        case .hideHandles: "hide_handles"
        case .hideQueryAndHandles: "hide_query_and_handles"
        case .showOnlySnapshot: "show_only_snapshot"
        case .hideHandlesAndFooter: "hide_handles_and_footer"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestOptionsMonitorOptions {
    public enum NotificationPresetName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case showAll
        case hideAll
        case hideQuery
        case hideHandles
        case hideQueryAndHandles
        case showOnlySnapshot
        case hideHandlesAndFooter
        case other(String)
    }
}
