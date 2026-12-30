import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringStandardRulePayload: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.SecurityMonitoringRuleCaseCreate]
        @Named("isEnabled")
        public var isEnabled: Bool
        public var message: String
        public var name: String
        public var options: Datadog.SecurityMonitoringRuleOptions
        public var queries: [Datadog.SecurityMonitoringStandardRuleQuery]
        @Named("calculatedFields")
        public var calculatedFields: [Datadog.CalculatedField]?
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        @Named("groupSignalsBy")
        public var groupSignalsBy: [String]?
        @Named("hasExtendedTitle")
        public var hasExtendedTitle: Bool?
        @Named("referenceTables")
        public var referenceTables: [Datadog.SecurityMonitoringReferenceTable]?
        @Named("schedulingOptions")
        public var schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions?
        public var tags: [String]?
        @Named("thirdPartyCases")
        public var thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCaseCreate]?
        public var type: Datadog.SecurityMonitoringStandardRulePayload.TypeValue?

        @inline(never)
        public init(
            cases: [Datadog.SecurityMonitoringRuleCaseCreate],
            isEnabled: Bool,
            message: String,
            name: String,
            options: Datadog.SecurityMonitoringRuleOptions,
            queries: [Datadog.SecurityMonitoringStandardRuleQuery],
            calculatedFields: [Datadog.CalculatedField]? = nil,
            customMessage: String? = nil,
            customName: String? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            groupSignalsBy: [String]? = nil,
            hasExtendedTitle: Bool? = nil,
            referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
            schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions? = nil,
            tags: [String]? = nil,
            thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCaseCreate]? = nil,
            type: Datadog.SecurityMonitoringStandardRulePayload.TypeValue? = nil
        ) {
            self.cases = cases
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.calculatedFields = calculatedFields
            self.customMessage = customMessage
            self.customName = customName
            self.filters = filters
            self.groupSignalsBy = groupSignalsBy
            self.hasExtendedTitle = hasExtendedTitle
            self.referenceTables = referenceTables
            self.schedulingOptions = schedulingOptions
            self.tags = tags
            self.thirdPartyCases = thirdPartyCases
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringStandardRulePayload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_security": .apiSecurity
            case "application_security": .applicationSecurity
            case "log_detection": .logDetection
            case "workload_activity": .workloadActivity
            case "workload_security": .workloadSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiSecurity: "api_security"
        case .applicationSecurity: "application_security"
        case .logDetection: "log_detection"
        case .workloadActivity: "workload_activity"
        case .workloadSecurity: "workload_security"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringStandardRulePayload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiSecurity
        case applicationSecurity
        case logDetection
        case workloadActivity
        case workloadSecurity
        case other(String)
    }
}
