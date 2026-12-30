public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_24
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptions: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.MonitorOptionsAggregation?
        public var deviceIds: [Datadog.MonitorOptions.DeviceIds]?
        public var enableLogsSample: Bool?
        public var enableSamples: Bool?
        public var escalationMessage: String?
        public var evaluationDelay: Int64?
        public var groupRetentionDuration: String?
        public var groupbySimpleMonitor: Bool?
        public var includeTags: Bool?
        public var locked: Bool?
        public var minFailureDuration: Int64?
        public var minLocationFailed: Int64?
        public var newGroupDelay: Int64?
        public var newHostDelay: Int64?
        public var noDataTimeframe: Int64?
        public var notificationPresetName: Datadog.MonitorOptions.NotificationPresetName?
        public var notifyAudit: Bool?
        public var notifyBy: [String]?
        public var notifyNoData: Bool?
        public var onMissingData: Datadog.MonitorOptions.OnMissingData?
        public var renotifyInterval: Int64?
        public var renotifyOccurrences: Int64?
        public var renotifyStatuses: [Datadog.MonitorOptions.RenotifyStatuses]?
        public var requireFullWindow: Bool?
        public var schedulingOptions: Datadog.MonitorOptionsSchedulingOptions?
        public var silenced: [String: Int64?]?
        public var syntheticsCheckId: String?
        public var thresholdWindows: Datadog.MonitorThresholdWindowOptions?
        public var thresholds: Datadog.MonitorThresholds?
        public var timeoutH: Int64?
        public var variables: [Datadog.MonitorFormulaAndFunctionQueryDefinition]?

        public init(
            aggregation: Datadog.MonitorOptionsAggregation? = nil,
            deviceIds: [Datadog.MonitorOptions.DeviceIds]? = nil,
            enableLogsSample: Bool? = nil,
            enableSamples: Bool? = nil,
            escalationMessage: String? = nil,
            evaluationDelay: Int64? = nil,
            groupRetentionDuration: String? = nil,
            groupbySimpleMonitor: Bool? = nil,
            includeTags: Bool? = nil,
            locked: Bool? = nil,
            minFailureDuration: Int64? = nil,
            minLocationFailed: Int64? = nil,
            newGroupDelay: Int64? = nil,
            newHostDelay: Int64? = nil,
            noDataTimeframe: Int64? = nil,
            notificationPresetName: Datadog.MonitorOptions.NotificationPresetName? = nil,
            notifyAudit: Bool? = nil,
            notifyBy: [String]? = nil,
            notifyNoData: Bool? = nil,
            onMissingData: Datadog.MonitorOptions.OnMissingData? = nil,
            renotifyInterval: Int64? = nil,
            renotifyOccurrences: Int64? = nil,
            renotifyStatuses: [Datadog.MonitorOptions.RenotifyStatuses]? = nil,
            requireFullWindow: Bool? = nil,
            schedulingOptions: Datadog.MonitorOptionsSchedulingOptions? = nil,
            silenced: [String: Int64?]? = nil,
            syntheticsCheckId: String? = nil,
            thresholdWindows: Datadog.MonitorThresholdWindowOptions? = nil,
            thresholds: Datadog.MonitorThresholds? = nil,
            timeoutH: Int64? = nil,
            variables: [Datadog.MonitorFormulaAndFunctionQueryDefinition]? = nil
        ) {
            self.aggregation = aggregation
            self.deviceIds = deviceIds
            self.enableLogsSample = enableLogsSample
            self.enableSamples = enableSamples
            self.escalationMessage = escalationMessage
            self.evaluationDelay = evaluationDelay
            self.groupRetentionDuration = groupRetentionDuration
            self.groupbySimpleMonitor = groupbySimpleMonitor
            self.includeTags = includeTags
            self.locked = locked
            self.minFailureDuration = minFailureDuration
            self.minLocationFailed = minLocationFailed
            self.newGroupDelay = newGroupDelay
            self.newHostDelay = newHostDelay
            self.noDataTimeframe = noDataTimeframe
            self.notificationPresetName = notificationPresetName
            self.notifyAudit = notifyAudit
            self.notifyBy = notifyBy
            self.notifyNoData = notifyNoData
            self.onMissingData = onMissingData
            self.renotifyInterval = renotifyInterval
            self.renotifyOccurrences = renotifyOccurrences
            self.renotifyStatuses = renotifyStatuses
            self.requireFullWindow = requireFullWindow
            self.schedulingOptions = schedulingOptions
            self.silenced = silenced
            self.syntheticsCheckId = syntheticsCheckId
            self.thresholdWindows = thresholdWindows
            self.thresholds = thresholds
            self.timeoutH = timeoutH
            self.variables = variables
        }
    }
}

extension Datadog.MonitorOptions.DeviceIds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "laptop_large": .laptopLarge
            case "tablet": .tablet
            case "mobile_small": .mobileSmall
            case "chrome.laptop_large": .chromeLaptopLarge
            case "chrome.tablet": .chromeTablet
            case "chrome.mobile_small": .chromeMobileSmall
            case "firefox.laptop_large": .firefoxLaptopLarge
            case "firefox.tablet": .firefoxTablet
            case "firefox.mobile_small": .firefoxMobileSmall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .laptopLarge: "laptop_large"
        case .tablet: "tablet"
        case .mobileSmall: "mobile_small"
        case .chromeLaptopLarge: "chrome.laptop_large"
        case .chromeTablet: "chrome.tablet"
        case .chromeMobileSmall: "chrome.mobile_small"
        case .firefoxLaptopLarge: "firefox.laptop_large"
        case .firefoxTablet: "firefox.tablet"
        case .firefoxMobileSmall: "firefox.mobile_small"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorOptions.NotificationPresetName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show_all": .showAll
            case "hide_query": .hideQuery
            case "hide_handles": .hideHandles
            case "hide_all": .hideAll
            case "hide_query_and_handles": .hideQueryAndHandles
            case "show_only_snapshot": .showOnlySnapshot
            case "hide_handles_and_footer": .hideHandlesAndFooter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .showAll: "show_all"
        case .hideQuery: "hide_query"
        case .hideHandles: "hide_handles"
        case .hideAll: "hide_all"
        case .hideQueryAndHandles: "hide_query_and_handles"
        case .showOnlySnapshot: "show_only_snapshot"
        case .hideHandlesAndFooter: "hide_handles_and_footer"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorOptions.OnMissingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "show_no_data": .showNoData
            case "show_and_notify_no_data": .showAndNotifyNoData
            case "resolve": .resolve
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .showNoData: "show_no_data"
        case .showAndNotifyNoData: "show_and_notify_no_data"
        case .resolve: "resolve"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorOptions.RenotifyStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alert": .alert
            case "warn": .warn
            case "no data": .noData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "alert"
        case .warn: "warn"
        case .noData: "no data"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorOptions {
    public enum DeviceIds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case laptopLarge
        case tablet
        case mobileSmall
        case chromeLaptopLarge
        case chromeTablet
        case chromeMobileSmall
        case firefoxLaptopLarge
        case firefoxTablet
        case firefoxMobileSmall
        case other(String)
    }
}

extension Datadog.MonitorOptions {
    public enum NotificationPresetName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case showAll
        case hideQuery
        case hideHandles
        case hideAll
        case hideQueryAndHandles
        case showOnlySnapshot
        case hideHandlesAndFooter
        case other(String)
    }
}

extension Datadog.MonitorOptions {
    public enum OnMissingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case showNoData
        case showAndNotifyNoData
        case resolve
        case other(String)
    }
}

extension Datadog.MonitorOptions {
    public enum RenotifyStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case warn
        case noData
        case other(String)
    }
}
