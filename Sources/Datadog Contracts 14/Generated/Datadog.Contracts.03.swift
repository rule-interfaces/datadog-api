public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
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

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downtime: Downtime.Interface, Sendable {
        public protocol Interface {
            var cancel: DatadogContracts14.V1.Downtime.Cancel { get }
            func list(_ query: DatadogContracts14.V1.Downtime.Request.ListQuery) async throws(Datadog.Failure) -> [Datadog.Downtime]
            func create(_ request: DatadogContracts14.V1.Downtime.Request.Create) async throws(Datadog.Failure) -> Datadog.Downtime
            func get(downtimeId: Int64) async throws(Datadog.Failure) -> Datadog.Downtime
            func update(downtimeId: Int64, _ request: DatadogContracts14.V1.Downtime.Request.Update) async throws(Datadog.Failure) -> Datadog.Downtime
            func delete(downtimeId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V1.Downtime: HTTP.Interface {}

extension DatadogContracts14.V1.Downtime.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/downtime"
        HTTP.Query.form(DatadogContracts14.V1.Downtime.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V1.Downtime.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/downtime"
        HTTP.Body.json(DatadogContracts14.V1.Downtime.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Downtime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/downtime"
        \.downtimeId
    }
}

extension DatadogContracts14.V1.Downtime.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/downtime"
        \.downtimeId
        HTTP.Body.json(DatadogContracts14.V1.Downtime.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Downtime.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/downtime"
        \.downtimeId
    }
}

extension DatadogContracts14.V1.Downtime {
    public enum Request {}
}

extension DatadogContracts14.V1.Downtime.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var currentOnly: Bool?
        public var withCreator: Bool?

        public init(currentOnly: Bool? = nil, withCreator: Bool? = nil) {
            self.currentOnly = currentOnly
            self.withCreator = withCreator
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var activeChild: Datadog.DowntimeChild?
        public var canceled: Int64?
        public var creatorId: Int32?
        public var disabled: Bool?
        public var downtimeType: Int32?
        public var end: Int64?
        public var id: Int64?
        public var message: String?
        public var monitorId: Int64?
        public var monitorTags: [String]?
        public var muteFirstRecoveryNotification: Bool?
        public var notifyEndStates: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndStates]?
        public var notifyEndTypes: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndTypes]?
        public var parentId: Int64?
        public var recurrence: Datadog.DowntimeRecurrence?
        public var scope: [String]?
        public var start: Int64?
        public var timezone: String?
        public var updaterId: Int32?

        public init(
            active: Bool? = nil,
            activeChild: Datadog.DowntimeChild? = nil,
            canceled: Int64? = nil,
            creatorId: Int32? = nil,
            disabled: Bool? = nil,
            downtimeType: Int32? = nil,
            end: Int64? = nil,
            id: Int64? = nil,
            message: String? = nil,
            monitorId: Int64? = nil,
            monitorTags: [String]? = nil,
            muteFirstRecoveryNotification: Bool? = nil,
            notifyEndStates: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndStates]? = nil,
            notifyEndTypes: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndTypes]? = nil,
            parentId: Int64? = nil,
            recurrence: Datadog.DowntimeRecurrence? = nil,
            scope: [String]? = nil,
            start: Int64? = nil,
            timezone: String? = nil,
            updaterId: Int32? = nil
        ) {
            self.active = active
            self.activeChild = activeChild
            self.canceled = canceled
            self.creatorId = creatorId
            self.disabled = disabled
            self.downtimeType = downtimeType
            self.end = end
            self.id = id
            self.message = message
            self.monitorId = monitorId
            self.monitorTags = monitorTags
            self.muteFirstRecoveryNotification = muteFirstRecoveryNotification
            self.notifyEndStates = notifyEndStates
            self.notifyEndTypes = notifyEndTypes
            self.parentId = parentId
            self.recurrence = recurrence
            self.scope = scope
            self.start = start
            self.timezone = timezone
            self.updaterId = updaterId
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var activeChild: Datadog.DowntimeChild?
        public var canceled: Int64?
        public var creatorId: Int32?
        public var disabled: Bool?
        public var downtimeType: Int32?
        public var end: Int64?
        public var id: Int64?
        public var message: String?
        public var monitorId: Int64?
        public var monitorTags: [String]?
        public var muteFirstRecoveryNotification: Bool?
        public var notifyEndStates: [DatadogContracts14.V1.Downtime.Request.Update.NotifyEndStates]?
        public var notifyEndTypes: [DatadogContracts14.V1.Downtime.Request.Update.NotifyEndTypes]?
        public var parentId: Int64?
        public var recurrence: Datadog.DowntimeRecurrence?
        public var scope: [String]?
        public var start: Int64?
        public var timezone: String?
        public var updaterId: Int32?

        public init(
            active: Bool? = nil,
            activeChild: Datadog.DowntimeChild? = nil,
            canceled: Int64? = nil,
            creatorId: Int32? = nil,
            disabled: Bool? = nil,
            downtimeType: Int32? = nil,
            end: Int64? = nil,
            id: Int64? = nil,
            message: String? = nil,
            monitorId: Int64? = nil,
            monitorTags: [String]? = nil,
            muteFirstRecoveryNotification: Bool? = nil,
            notifyEndStates: [DatadogContracts14.V1.Downtime.Request.Update.NotifyEndStates]? = nil,
            notifyEndTypes: [DatadogContracts14.V1.Downtime.Request.Update.NotifyEndTypes]? = nil,
            parentId: Int64? = nil,
            recurrence: Datadog.DowntimeRecurrence? = nil,
            scope: [String]? = nil,
            start: Int64? = nil,
            timezone: String? = nil,
            updaterId: Int32? = nil
        ) {
            self.active = active
            self.activeChild = activeChild
            self.canceled = canceled
            self.creatorId = creatorId
            self.disabled = disabled
            self.downtimeType = downtimeType
            self.end = end
            self.id = id
            self.message = message
            self.monitorId = monitorId
            self.monitorTags = monitorTags
            self.muteFirstRecoveryNotification = muteFirstRecoveryNotification
            self.notifyEndStates = notifyEndStates
            self.notifyEndTypes = notifyEndTypes
            self.parentId = parentId
            self.recurrence = recurrence
            self.scope = scope
            self.start = start
            self.timezone = timezone
            self.updaterId = updaterId
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request.Create.NotifyEndStates {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alert": .alert
            case "no data": .noData
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "alert"
        case .noData: "no data"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request.Create.NotifyEndTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request.Create {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension DatadogContracts14.V1.Downtime.Request.Create {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}

extension DatadogContracts14.V1.Downtime.Request.Update.NotifyEndStates {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alert": .alert
            case "no data": .noData
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "alert"
        case .noData: "no data"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request.Update.NotifyEndTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension DatadogContracts14.V1.Downtime.Request.Update {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension DatadogContracts14.V1.Downtime.Request.Update {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}
