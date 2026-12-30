public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.ApplicationSecurityWafExclusionFilterCondition]?
        public var description: String?
        public var enabled: Bool?
        public var eventQuery: String?
        public var inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput]?
        public var ipList: [String]?
        public var metadata: Datadog.ApplicationSecurityWafExclusionFilterMetadata?
        public var onMatch: String?
        public var parameters: [String]?
        public var pathGlob: String?
        public var rulesTarget: [Datadog.ApplicationSecurityWafExclusionFilterRulesTarget]?
        public var scope: [Datadog.ApplicationSecurityWafExclusionFilterScope]?
        public var searchQuery: String?

        public init(
            conditions: [Datadog.ApplicationSecurityWafExclusionFilterCondition]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            eventQuery: String? = nil,
            inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput]? = nil,
            ipList: [String]? = nil,
            metadata: Datadog.ApplicationSecurityWafExclusionFilterMetadata? = nil,
            onMatch: String? = nil,
            parameters: [String]? = nil,
            pathGlob: String? = nil,
            rulesTarget: [Datadog.ApplicationSecurityWafExclusionFilterRulesTarget]? = nil,
            scope: [Datadog.ApplicationSecurityWafExclusionFilterScope]? = nil,
            searchQuery: String? = nil
        ) {
            self.conditions = conditions
            self.description = description
            self.enabled = enabled
            self.eventQuery = eventQuery
            self.inputs = inputs
            self.ipList = ipList
            self.metadata = metadata
            self.onMatch = onMatch
            self.parameters = parameters
            self.pathGlob = pathGlob
            self.rulesTarget = rulesTarget
            self.scope = scope
            self.searchQuery = searchQuery
        }
    }
}
