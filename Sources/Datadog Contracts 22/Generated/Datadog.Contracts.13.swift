public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_15
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts22.V1.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.EventListResponse
            func create(_ request: DatadogContracts22.V1.Events.Request.Create) async throws(Datadog.Failure) -> Datadog.V1EventCreateResponse
            func get(eventId: Int64) async throws(Datadog.Failure) -> Datadog.V1EventResponse
        }
    }
}

extension DatadogContracts22.V1.Events: HTTP.Interface {}

extension DatadogContracts22.V1.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/events"
        HTTP.Query.form(DatadogContracts22.V1.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts22.V1.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/events"
        HTTP.Body.json(DatadogContracts22.V1.Events.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/events"
        \.eventId
    }
}

extension DatadogContracts22.V1.Events {
    public enum Request {}
}

extension DatadogContracts22.V1.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var start: Int64
        public var end: Int64
        public var priority: DatadogContracts22.V1.Events.Request.ListQuery.Priority?
        public var sources: String?
        public var tags: String?
        public var unaggregated: Bool?
        public var excludeAggregate: Bool?
        public var page: Int32?

        public init(
            start: Int64,
            end: Int64,
            priority: DatadogContracts22.V1.Events.Request.ListQuery.Priority? = nil,
            sources: String? = nil,
            tags: String? = nil,
            unaggregated: Bool? = nil,
            excludeAggregate: Bool? = nil,
            page: Int32? = nil
        ) {
            self.start = start
            self.end = end
            self.priority = priority
            self.sources = sources
            self.tags = tags
            self.unaggregated = unaggregated
            self.excludeAggregate = excludeAggregate
            self.page = page
        }
    }
}

extension DatadogContracts22.V1.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var title: String
        public var aggregationKey: String?
        public var alertType: DatadogContracts22.V1.Events.Request.Create.AlertType?
        public var dateHappened: Int64?
        public var deviceName: String?
        public var host: String?
        public var priority: DatadogContracts22.V1.Events.Request.Create.Priority?
        public var relatedEventId: Int64?
        public var sourceTypeName: String?
        public var tags: [String]?

        public init(
            text: String,
            title: String,
            aggregationKey: String? = nil,
            alertType: DatadogContracts22.V1.Events.Request.Create.AlertType? = nil,
            dateHappened: Int64? = nil,
            deviceName: String? = nil,
            host: String? = nil,
            priority: DatadogContracts22.V1.Events.Request.Create.Priority? = nil,
            relatedEventId: Int64? = nil,
            sourceTypeName: String? = nil,
            tags: [String]? = nil
        ) {
            self.text = text
            self.title = title
            self.aggregationKey = aggregationKey
            self.alertType = alertType
            self.dateHappened = dateHappened
            self.deviceName = deviceName
            self.host = host
            self.priority = priority
            self.relatedEventId = relatedEventId
            self.sourceTypeName = sourceTypeName
            self.tags = tags
        }
    }
}

extension DatadogContracts22.V1.Events.Request.ListQuery.Priority {
    public var description: String { rawValue }
}

extension DatadogContracts22.V1.Events.Request.ListQuery {
    public enum Priority: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case normal
        case low
    }
}

extension DatadogContracts22.V1.Events.Request.Create.AlertType {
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

extension DatadogContracts22.V1.Events.Request.Create.Priority {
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

extension DatadogContracts22.V1.Events.Request.Create {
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

extension DatadogContracts22.V1.Events.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case low
        case other(String)
    }
}
