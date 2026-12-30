public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var monitorIdentifier: Datadog.DowntimeMonitorIdentifier
        public var scope: String
        public var displayTimezone: String?
        public var message: String?
        public var muteFirstRecoveryNotification: Bool?
        public var notifyEndStates: [Datadog.DowntimeCreateRequestAttributes.NotifyEndStates]?
        public var notifyEndTypes: [Datadog.DowntimeCreateRequestAttributes.NotifyEndTypes]?
        public var runAs: [Datadog.DowntimeRunAsItem]?
        public var schedule: Datadog.DowntimeScheduleCreateRequest?

        public init(
            monitorIdentifier: Datadog.DowntimeMonitorIdentifier,
            scope: String,
            displayTimezone: String? = nil,
            message: String? = nil,
            muteFirstRecoveryNotification: Bool? = nil,
            notifyEndStates: [Datadog.DowntimeCreateRequestAttributes.NotifyEndStates]? = nil,
            notifyEndTypes: [Datadog.DowntimeCreateRequestAttributes.NotifyEndTypes]? = nil,
            runAs: [Datadog.DowntimeRunAsItem]? = nil,
            schedule: Datadog.DowntimeScheduleCreateRequest? = nil
        ) {
            self.monitorIdentifier = monitorIdentifier
            self.scope = scope
            self.displayTimezone = displayTimezone
            self.message = message
            self.muteFirstRecoveryNotification = muteFirstRecoveryNotification
            self.notifyEndStates = notifyEndStates
            self.notifyEndTypes = notifyEndTypes
            self.runAs = runAs
            self.schedule = schedule
        }
    }
}

extension Datadog.DowntimeCreateRequestAttributes.NotifyEndStates {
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

extension Datadog.DowntimeCreateRequestAttributes.NotifyEndTypes {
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

extension Datadog.DowntimeCreateRequestAttributes {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension Datadog.DowntimeCreateRequestAttributes {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}
