public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorStateGroup: Hashable, Sendable, JSON.Coded {
        public var lastNodataTs: Int64?
        public var lastNotifiedTs: Int64?
        public var lastResolvedTs: Int64?
        public var lastTriggeredTs: Int64?
        public var name: String?
        public var status: Datadog.MonitorStateGroup.Status?

        public init(
            lastNodataTs: Int64? = nil,
            lastNotifiedTs: Int64? = nil,
            lastResolvedTs: Int64? = nil,
            lastTriggeredTs: Int64? = nil,
            name: String? = nil,
            status: Datadog.MonitorStateGroup.Status? = nil
        ) {
            self.lastNodataTs = lastNodataTs
            self.lastNotifiedTs = lastNotifiedTs
            self.lastResolvedTs = lastResolvedTs
            self.lastTriggeredTs = lastTriggeredTs
            self.name = name
            self.status = status
        }
    }
}

extension Datadog.MonitorStateGroup.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Alert": .alert
            case "Ignored": .ignored
            case "No Data": .noData
            case "OK": .ok
            case "Skipped": .skipped
            case "Unknown": .unknown
            case "Warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "Alert"
        case .ignored: "Ignored"
        case .noData: "No Data"
        case .ok: "OK"
        case .skipped: "Skipped"
        case .unknown: "Unknown"
        case .warn: "Warn"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorStateGroup {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case ignored
        case noData
        case ok
        case skipped
        case unknown
        case warn
        case other(String)
    }
}
