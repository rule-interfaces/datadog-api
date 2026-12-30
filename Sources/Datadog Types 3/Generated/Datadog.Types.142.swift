public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleScope: Hashable, Sendable, JSON.Coded {
        public var findingTypes: [Datadog.FindingNotificationRuleScope.FindingTypes]
        public var query: String?

        public init(findingTypes: [Datadog.FindingNotificationRuleScope.FindingTypes], query: String? = nil) {
            self.findingTypes = findingTypes
            self.query = query
        }
    }
}

extension Datadog.FindingNotificationRuleScope.FindingTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_security": .apiSecurity
            case "attack_path": .attackPath
            case "host_and_container_vulnerability": .hostAndContainerVulnerability
            case "iac_misconfiguration": .iacMisconfiguration
            case "identity_risk": .identityRisk
            case "library_vulnerability": .libraryVulnerability
            case "misconfiguration": .misconfiguration
            case "runtime_code_vulnerability": .runtimeCodeVulnerability
            case "secret": .secret
            case "sensitive_data": .sensitiveData
            case "static_code_vulnerability": .staticCodeVulnerability
            case "workload_activity": .workloadActivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiSecurity: "api_security"
        case .attackPath: "attack_path"
        case .hostAndContainerVulnerability: "host_and_container_vulnerability"
        case .iacMisconfiguration: "iac_misconfiguration"
        case .identityRisk: "identity_risk"
        case .libraryVulnerability: "library_vulnerability"
        case .misconfiguration: "misconfiguration"
        case .runtimeCodeVulnerability: "runtime_code_vulnerability"
        case .secret: "secret"
        case .sensitiveData: "sensitive_data"
        case .staticCodeVulnerability: "static_code_vulnerability"
        case .workloadActivity: "workload_activity"
        case .other(let value): value
        }
    }
}

extension Datadog.FindingNotificationRuleScope {
    public enum FindingTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiSecurity
        case attackPath
        case hostAndContainerVulnerability
        case iacMisconfiguration
        case identityRisk
        case libraryVulnerability
        case misconfiguration
        case runtimeCodeVulnerability
        case secret
        case sensitiveData
        case staticCodeVulnerability
        case workloadActivity
        case other(String)
    }
}
