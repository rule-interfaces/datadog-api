public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var displayTimezone: String?
        public var message: String?
        public var monitorIdentifier: Datadog.DowntimeMonitorIdentifier?
        public var muteFirstRecoveryNotification: Bool?
        public var notifyEndStates: [Datadog.DowntimeUpdateRequestAttributes.NotifyEndStates]?
        public var notifyEndTypes: [Datadog.DowntimeUpdateRequestAttributes.NotifyEndTypes]?
        public var runAs: [Datadog.DowntimeRunAsItem]?
        public var schedule: Datadog.DowntimeScheduleUpdateRequest?
        public var scope: String?

        public init(
            displayTimezone: String? = nil,
            message: String? = nil,
            monitorIdentifier: Datadog.DowntimeMonitorIdentifier? = nil,
            muteFirstRecoveryNotification: Bool? = nil,
            notifyEndStates: [Datadog.DowntimeUpdateRequestAttributes.NotifyEndStates]? = nil,
            notifyEndTypes: [Datadog.DowntimeUpdateRequestAttributes.NotifyEndTypes]? = nil,
            runAs: [Datadog.DowntimeRunAsItem]? = nil,
            schedule: Datadog.DowntimeScheduleUpdateRequest? = nil,
            scope: String? = nil
        ) {
            self.displayTimezone = displayTimezone
            self.message = message
            self.monitorIdentifier = monitorIdentifier
            self.muteFirstRecoveryNotification = muteFirstRecoveryNotification
            self.notifyEndStates = notifyEndStates
            self.notifyEndTypes = notifyEndTypes
            self.runAs = runAs
            self.schedule = schedule
            self.scope = scope
        }
    }
}

extension Datadog.DowntimeUpdateRequestAttributes.NotifyEndStates {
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

extension Datadog.DowntimeUpdateRequestAttributes.NotifyEndTypes {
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

extension Datadog.DowntimeUpdateRequestAttributes {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension Datadog.DowntimeUpdateRequestAttributes {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}
