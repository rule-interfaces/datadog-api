import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalRulePayload: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.SecurityMonitoringRuleCaseCreate]
        @Named("isEnabled")
        public var isEnabled: Bool
        public var message: String
        public var name: String
        public var options: Datadog.SecurityMonitoringRuleOptions
        public var queries: [Datadog.SecurityMonitoringSignalRuleQuery]
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        @Named("hasExtendedTitle")
        public var hasExtendedTitle: Bool?
        public var tags: [String]?
        public var type: String?

        public init(
            cases: [Datadog.SecurityMonitoringRuleCaseCreate],
            isEnabled: Bool,
            message: String,
            name: String,
            options: Datadog.SecurityMonitoringRuleOptions,
            queries: [Datadog.SecurityMonitoringSignalRuleQuery],
            customMessage: String? = nil,
            customName: String? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            hasExtendedTitle: Bool? = nil,
            tags: [String]? = nil,
            type: String? = nil
        ) {
            self.cases = cases
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.queries = queries
            self.customMessage = customMessage
            self.customName = customName
            self.filters = filters
            self.hasExtendedTitle = hasExtendedTitle
            self.tags = tags
            self.type = type
        }
    }
}
