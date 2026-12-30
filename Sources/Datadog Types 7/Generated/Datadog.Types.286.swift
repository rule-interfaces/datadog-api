public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackVulnerabilityDetails: Hashable, Sendable, JSON.Coded {
        public var cpActivation: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.CpActivation
        public var dataLastSeen: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.DataLastSeen
        public var integrationInstalledStatus: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.IntegrationInstalledStatus
        public let type: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.TypeValue

        public init(
            cpActivation: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.CpActivation,
            dataLastSeen: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.DataLastSeen,
            integrationInstalledStatus: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.IntegrationInstalledStatus
        ) {
            self.cpActivation = cpActivation
            self.dataLastSeen = dataLastSeen
            self.integrationInstalledStatus = integrationInstalledStatus
            self.type = .vulnerability
        }

        private init(
            cpActivation: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.CpActivation,
            dataLastSeen: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.DataLastSeen,
            integrationInstalledStatus: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.IntegrationInstalledStatus,
            type: Datadog.SecurityMonitoringContentPackVulnerabilityDetails.TypeValue
        ) {
            self.cpActivation = cpActivation
            self.dataLastSeen = dataLastSeen
            self.integrationInstalledStatus = integrationInstalledStatus
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails.CpActivation {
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

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails.DataLastSeen {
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

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails.IntegrationInstalledStatus {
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

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails {
    public enum CpActivation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neverActivated
        case activated
        case deactivated
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails {
    public enum DataLastSeen: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSeen
        case within24Hours
        case within24To72Hours
        case over72HTo30D
        case over30D
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails {
    public enum IntegrationInstalledStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installed
        case available
        case partiallyInstalled
        case detected
        case error
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackVulnerabilityDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vulnerability
    }
}
