public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Event: Hashable, Sendable, JSON.Coded {
        public var alertType: Datadog.V1Event.AlertType?
        public var dateHappened: Int64?
        public var deviceName: String?
        public var host: String?
        public var id: Int64?
        public var idStr: String?
        public var payload: String?
        public var priority: Datadog.V1Event.Priority?
        public var sourceTypeName: String?
        public var tags: [String]?
        public var text: String?
        public var title: String?
        public var url: String?

        public init(
            alertType: Datadog.V1Event.AlertType? = nil,
            dateHappened: Int64? = nil,
            deviceName: String? = nil,
            host: String? = nil,
            id: Int64? = nil,
            idStr: String? = nil,
            payload: String? = nil,
            priority: Datadog.V1Event.Priority? = nil,
            sourceTypeName: String? = nil,
            tags: [String]? = nil,
            text: String? = nil,
            title: String? = nil,
            url: String? = nil
        ) {
            self.alertType = alertType
            self.dateHappened = dateHappened
            self.deviceName = deviceName
            self.host = host
            self.id = id
            self.idStr = idStr
            self.payload = payload
            self.priority = priority
            self.sourceTypeName = sourceTypeName
            self.tags = tags
            self.text = text
            self.title = title
            self.url = url
        }
    }
}

extension Datadog.V1Event.AlertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            case "info": .info
            case "success": .success
            case "user_update": .userUpdate
            case "recommendation": .recommendation
            case "snapshot": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .info: "info"
        case .success: "success"
        case .userUpdate: "user_update"
        case .recommendation: "recommendation"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Datadog.V1Event.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Datadog.V1Event {
    public enum AlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case info
        case success
        case userUpdate
        case recommendation
        case snapshot
        case other(String)
    }
}

extension Datadog.V1Event {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case low
        case other(String)
    }
}
