public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selectors: Hashable, Sendable, JSON.Coded {
        public var triggerSource: Datadog.Selectors.TriggerSource
        public var query: String?
        public var ruleTypes: [Datadog.Selectors.RuleTypes]?
        public var severities: [Datadog.Selectors.Severities]?

        public init(triggerSource: Datadog.Selectors.TriggerSource, query: String? = nil, ruleTypes: [Datadog.Selectors.RuleTypes]? = nil, severities: [Datadog.Selectors.Severities]? = nil) {
            self.triggerSource = triggerSource
            self.query = query
            self.ruleTypes = ruleTypes
            self.severities = severities
        }
    }
}

extension Datadog.Selectors.RuleTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application_security": .applicationSecurity
            case "log_detection": .logDetection
            case "workload_security": .workloadSecurity
            case "signal_correlation": .signalCorrelation
            case "cloud_configuration": .cloudConfiguration
            case "infrastructure_configuration": .infrastructureConfiguration
            case "application_code_vulnerability": .applicationCodeVulnerability
            case "application_library_vulnerability": .applicationLibraryVulnerability
            case "attack_path": .attackPath
            case "container_image_vulnerability": .containerImageVulnerability
            case "identity_risk": .identityRisk
            case "misconfiguration": .misconfiguration
            case "api_security": .apiSecurity
            case "host_vulnerability": .hostVulnerability
            case "iac_misconfiguration": .iacMisconfiguration
            case "sast_vulnerability": .sastVulnerability
            case "secret_vulnerability": .secretVulnerability
            case "workload_activity": .workloadActivity
            case "sensitive_data": .sensitiveData
            case "serverless_function_code_vulnerability": .serverlessFunctionCodeVulnerability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationSecurity: "application_security"
        case .logDetection: "log_detection"
        case .workloadSecurity: "workload_security"
        case .signalCorrelation: "signal_correlation"
        case .cloudConfiguration: "cloud_configuration"
        case .infrastructureConfiguration: "infrastructure_configuration"
        case .applicationCodeVulnerability: "application_code_vulnerability"
        case .applicationLibraryVulnerability: "application_library_vulnerability"
        case .attackPath: "attack_path"
        case .containerImageVulnerability: "container_image_vulnerability"
        case .identityRisk: "identity_risk"
        case .misconfiguration: "misconfiguration"
        case .apiSecurity: "api_security"
        case .hostVulnerability: "host_vulnerability"
        case .iacMisconfiguration: "iac_misconfiguration"
        case .sastVulnerability: "sast_vulnerability"
        case .secretVulnerability: "secret_vulnerability"
        case .workloadActivity: "workload_activity"
        case .sensitiveData: "sensitive_data"
        case .serverlessFunctionCodeVulnerability: "serverless_function_code_vulnerability"
        case .other(let value): value
        }
    }
}

extension Datadog.Selectors.Severities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "unknown": .unknown
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .unknown: "unknown"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Datadog.Selectors.TriggerSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "security_findings": .securityFindings
            case "security_signals": .securitySignals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityFindings: "security_findings"
        case .securitySignals: "security_signals"
        case .other(let value): value
        }
    }
}

extension Datadog.Selectors {
    public enum RuleTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationSecurity
        case logDetection
        case workloadSecurity
        case signalCorrelation
        case cloudConfiguration
        case infrastructureConfiguration
        case applicationCodeVulnerability
        case applicationLibraryVulnerability
        case attackPath
        case containerImageVulnerability
        case identityRisk
        case misconfiguration
        case apiSecurity
        case hostVulnerability
        case iacMisconfiguration
        case sastVulnerability
        case secretVulnerability
        case workloadActivity
        case sensitiveData
        case serverlessFunctionCodeVulnerability
        case other(String)
    }
}

extension Datadog.Selectors {
    public enum Severities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unknown
        case info
        case other(String)
    }
}

extension Datadog.Selectors {
    public enum TriggerSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityFindings
        case securitySignals
        case other(String)
    }
}
