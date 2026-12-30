public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackLogsDetails: Hashable, Sendable, JSON.Coded {
        public var cpActivation: Datadog.SecurityMonitoringContentPackLogsDetails.CpActivation
        public var dataLastSeen: Datadog.SecurityMonitoringContentPackLogsDetails.DataLastSeen
        public var filtersConfigured: Bool
        public var integrationInstalledStatus: Datadog.SecurityMonitoringContentPackLogsDetails.IntegrationInstalledStatus
        public var logsSeenFromAnyIndex: Bool
        public var siemIndexIncorrect: Bool
        public let type: Datadog.SecurityMonitoringContentPackLogsDetails.TypeValue

        public init(
            cpActivation: Datadog.SecurityMonitoringContentPackLogsDetails.CpActivation,
            dataLastSeen: Datadog.SecurityMonitoringContentPackLogsDetails.DataLastSeen,
            filtersConfigured: Bool,
            integrationInstalledStatus: Datadog.SecurityMonitoringContentPackLogsDetails.IntegrationInstalledStatus,
            logsSeenFromAnyIndex: Bool,
            siemIndexIncorrect: Bool
        ) {
            self.cpActivation = cpActivation
            self.dataLastSeen = dataLastSeen
            self.filtersConfigured = filtersConfigured
            self.integrationInstalledStatus = integrationInstalledStatus
            self.logsSeenFromAnyIndex = logsSeenFromAnyIndex
            self.siemIndexIncorrect = siemIndexIncorrect
            self.type = .logs
        }

        private init(
            cpActivation: Datadog.SecurityMonitoringContentPackLogsDetails.CpActivation,
            dataLastSeen: Datadog.SecurityMonitoringContentPackLogsDetails.DataLastSeen,
            filtersConfigured: Bool,
            integrationInstalledStatus: Datadog.SecurityMonitoringContentPackLogsDetails.IntegrationInstalledStatus,
            logsSeenFromAnyIndex: Bool,
            siemIndexIncorrect: Bool,
            type: Datadog.SecurityMonitoringContentPackLogsDetails.TypeValue
        ) {
            self.cpActivation = cpActivation
            self.dataLastSeen = dataLastSeen
            self.filtersConfigured = filtersConfigured
            self.integrationInstalledStatus = integrationInstalledStatus
            self.logsSeenFromAnyIndex = logsSeenFromAnyIndex
            self.siemIndexIncorrect = siemIndexIncorrect
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails.CpActivation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never_activated": .neverActivated
            case "activated": .activated
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .neverActivated: "never_activated"
        case .activated: "activated"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails.DataLastSeen {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_seen": .notSeen
            case "within_24_hours": .within24Hours
            case "within_24_to_72_hours": .within24To72Hours
            case "over_72h_to_30d": .over72HTo30D
            case "over_30d": .over30D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notSeen: "not_seen"
        case .within24Hours: "within_24_hours"
        case .within24To72Hours: "within_24_to_72_hours"
        case .over72HTo30D: "over_72h_to_30d"
        case .over30D: "over_30d"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails.IntegrationInstalledStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installed": .installed
            case "available": .available
            case "partially_installed": .partiallyInstalled
            case "detected": .detected
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installed: "installed"
        case .available: "available"
        case .partiallyInstalled: "partially_installed"
        case .detected: "detected"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails {
    public enum CpActivation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neverActivated
        case activated
        case deactivated
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails {
    public enum DataLastSeen: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSeen
        case within24Hours
        case within24To72Hours
        case over72HTo30D
        case over30D
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails {
    public enum IntegrationInstalledStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installed
        case available
        case partiallyInstalled
        case detected
        case error
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackLogsDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
