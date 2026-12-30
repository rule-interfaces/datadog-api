public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Downtime: Hashable, Sendable, JSON.Coded {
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
        public var notifyEndStates: [Datadog.Downtime.NotifyEndStates]?
        public var notifyEndTypes: [Datadog.Downtime.NotifyEndTypes]?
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
            notifyEndStates: [Datadog.Downtime.NotifyEndStates]? = nil,
            notifyEndTypes: [Datadog.Downtime.NotifyEndTypes]? = nil,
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

extension Datadog.Downtime.NotifyEndStates {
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

extension Datadog.Downtime.NotifyEndTypes {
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

extension Datadog.Downtime {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension Datadog.Downtime {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}
