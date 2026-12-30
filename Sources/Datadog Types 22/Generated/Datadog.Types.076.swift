import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringStandardRuleTestPayload: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.SecurityMonitoringRuleCaseCreate]
        @Named("isEnabled")
        public var isEnabled: Bool
        public var message: String
        public var name: String
        public var options: Datadog.SecurityMonitoringRuleOptions
        public var queries: [Datadog.SecurityMonitoringStandardRuleQuery]
        @Named("calculatedFields")
        public var calculatedFields: [Datadog.CalculatedField]?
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
        public var type: String?

        public init(
            cases: [Datadog.SecurityMonitoringRuleCaseCreate],
            isEnabled: Bool,
            message: String,
            name: String,
            options: Datadog.SecurityMonitoringRuleOptions,
            queries: [Datadog.SecurityMonitoringStandardRuleQuery],
            calculatedFields: [Datadog.CalculatedField]? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            groupSignalsBy: [String]? = nil,
            hasExtendedTitle: Bool? = nil,
            referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
            schedulingOptions: Datadog.SecurityMonitoringSchedulingOptions? = nil,
            tags: [String]? = nil,
            thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCaseCreate]? = nil,
            type: String? = nil
        ) {
            self.cases = cases
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.calculatedFields = calculatedFields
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
