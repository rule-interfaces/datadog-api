public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackOnboardingDetails: Hashable, Sendable, JSON.Coded {
        public var logsSeenFromAnyIndex: Bool
        public let type: Datadog.SecurityMonitoringContentPackOnboardingDetails.TypeValue
        public var integrationInstalledStatus: Datadog.SecurityMonitoringContentPackOnboardingDetails.IntegrationInstalledStatus?

        public init(logsSeenFromAnyIndex: Bool, integrationInstalledStatus: Datadog.SecurityMonitoringContentPackOnboardingDetails.IntegrationInstalledStatus? = nil) {
            self.logsSeenFromAnyIndex = logsSeenFromAnyIndex
            self.integrationInstalledStatus = integrationInstalledStatus
            self.type = .onboarding
        }

        private init(
            logsSeenFromAnyIndex: Bool,
            type: Datadog.SecurityMonitoringContentPackOnboardingDetails.TypeValue,
            integrationInstalledStatus: Datadog.SecurityMonitoringContentPackOnboardingDetails.IntegrationInstalledStatus?
        ) {
            self.logsSeenFromAnyIndex = logsSeenFromAnyIndex
            self.type = type
            self.integrationInstalledStatus = integrationInstalledStatus
        }
    }
}

extension Datadog.SecurityMonitoringContentPackOnboardingDetails.IntegrationInstalledStatus {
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

extension Datadog.SecurityMonitoringContentPackOnboardingDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackOnboardingDetails {
    public enum IntegrationInstalledStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installed
        case available
        case partiallyInstalled
        case detected
        case error
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackOnboardingDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onboarding
    }
}
