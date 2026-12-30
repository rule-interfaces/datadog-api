public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var canceled: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var displayTimezone: String?
        public var message: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var monitorIdentifier: Datadog.DowntimeMonitorIdentifier?
        public var muteFirstRecoveryNotification: Bool?
        public var notifyEndStates: [Datadog.DowntimeResponseAttributes.NotifyEndStates]?
        public var notifyEndTypes: [Datadog.DowntimeResponseAttributes.NotifyEndTypes]?
        public var runAs: [Datadog.DowntimeRunAsItem]?
        public var schedule: Datadog.DowntimeScheduleResponse?
        public var scope: String?
        public var status: Datadog.DowntimeResponseAttributes.Status?

        public init(
            canceled: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayTimezone: String? = nil,
            message: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            monitorIdentifier: Datadog.DowntimeMonitorIdentifier? = nil,
            muteFirstRecoveryNotification: Bool? = nil,
            notifyEndStates: [Datadog.DowntimeResponseAttributes.NotifyEndStates]? = nil,
            notifyEndTypes: [Datadog.DowntimeResponseAttributes.NotifyEndTypes]? = nil,
            runAs: [Datadog.DowntimeRunAsItem]? = nil,
            schedule: Datadog.DowntimeScheduleResponse? = nil,
            scope: String? = nil,
            status: Datadog.DowntimeResponseAttributes.Status? = nil
        ) {
            self.canceled = canceled
            self.created = created
            self.displayTimezone = displayTimezone
            self.message = message
            self.modified = modified
            self.monitorIdentifier = monitorIdentifier
            self.muteFirstRecoveryNotification = muteFirstRecoveryNotification
            self.notifyEndStates = notifyEndStates
            self.notifyEndTypes = notifyEndTypes
            self.runAs = runAs
            self.schedule = schedule
            self.scope = scope
            self.status = status
        }
    }
}

extension Datadog.DowntimeResponseAttributes.NotifyEndStates {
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

extension Datadog.DowntimeResponseAttributes.NotifyEndTypes {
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

extension Datadog.DowntimeResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "ended": .ended
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .ended: "ended"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Datadog.DowntimeResponseAttributes {
    public enum NotifyEndStates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case noData
        case warn
        case other(String)
    }
}

extension Datadog.DowntimeResponseAttributes {
    public enum NotifyEndTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case expired
        case other(String)
    }
}

extension Datadog.DowntimeResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case ended
        case scheduled
        case other(String)
    }
}
