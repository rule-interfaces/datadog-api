public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorGroupSearchResult: Hashable, Sendable, JSON.Coded {
        public var group: String?
        public var groupTags: [String]?
        public var lastNodataTs: Int64?
        public var lastTriggeredTs: Int64?
        public var monitorId: Int64?
        public var monitorName: String?
        public var status: Datadog.MonitorGroupSearchResult.Status?

        public init(
            group: String? = nil,
            groupTags: [String]? = nil,
            lastNodataTs: Int64? = nil,
            lastTriggeredTs: Int64? = nil,
            monitorId: Int64? = nil,
            monitorName: String? = nil,
            status: Datadog.MonitorGroupSearchResult.Status? = nil
        ) {
            self.group = group
            self.groupTags = groupTags
            self.lastNodataTs = lastNodataTs
            self.lastTriggeredTs = lastTriggeredTs
            self.monitorId = monitorId
            self.monitorName = monitorName
            self.status = status
        }
    }
}

extension Datadog.MonitorGroupSearchResult.Status {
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

extension Datadog.MonitorGroupSearchResult {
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
