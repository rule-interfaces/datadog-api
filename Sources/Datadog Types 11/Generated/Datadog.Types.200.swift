public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregationKey: String?
        public var dateHappened: Int64?
        public var deviceName: String?
        public var duration: Int64?
        public var eventObject: String?
        public var evt: Datadog.Event?
        public var hostname: String?
        public var monitor: Datadog.MonitorType?
        public var monitorGroups: [String]?
        public var monitorId: Int64?
        public var priority: Datadog.EventAttributes.Priority?
        public var relatedEventId: Int64?
        public var service: String?
        public var sourceTypeName: String?
        public var sourcecategory: String?
        public var status: Datadog.EventAttributes.Status?
        public var tags: [String]?
        public var timestamp: Int64?
        public var title: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            aggregationKey: String? = nil,
            dateHappened: Int64? = nil,
            deviceName: String? = nil,
            duration: Int64? = nil,
            eventObject: String? = nil,
            evt: Datadog.Event? = nil,
            hostname: String? = nil,
            monitor: Datadog.MonitorType? = nil,
            monitorGroups: [String]? = nil,
            monitorId: Int64? = nil,
            priority: Datadog.EventAttributes.Priority? = nil,
            relatedEventId: Int64? = nil,
            service: String? = nil,
            sourceTypeName: String? = nil,
            sourcecategory: String? = nil,
            status: Datadog.EventAttributes.Status? = nil,
            tags: [String]? = nil,
            timestamp: Int64? = nil,
            title: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.aggregationKey = aggregationKey
            self.dateHappened = dateHappened
            self.deviceName = deviceName
            self.duration = duration
            self.eventObject = eventObject
            self.evt = evt
            self.hostname = hostname
            self.monitor = monitor
            self.monitorGroups = monitorGroups
            self.monitorId = monitorId
            self.priority = priority
            self.relatedEventId = relatedEventId
            self.service = service
            self.sourceTypeName = sourceTypeName
            self.sourcecategory = sourcecategory
            self.status = status
            self.tags = tags
            self.timestamp = timestamp
            self.title = title
            self.additional = additional
        }
    }
}

extension Datadog.EventAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "low": .low
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            case "5": ._5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .low: "low"
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case ._5: "5"
        case .other(let value): value
        }
    }
}

extension Datadog.EventAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failure": .failure
            case "error": .error
            case "warn": .warn
            case "warning": .warning
            case "ok": .ok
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
        case .failure: "failure"
        case .error: "error"
        case .warn: "warn"
        case .warning: "warning"
        case .ok: "ok"
        case .info: "info"
        case .success: "success"
        case .userUpdate: "user_update"
        case .recommendation: "recommendation"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Datadog.EventAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case low
        case _1
        case _2
        case _3
        case _4
        case _5
        case other(String)
    }
}

extension Datadog.EventAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failure
        case error
        case warn
        case warning
        case ok
        case info
        case success
        case userUpdate
        case recommendation
        case snapshot
        case other(String)
    }
}
