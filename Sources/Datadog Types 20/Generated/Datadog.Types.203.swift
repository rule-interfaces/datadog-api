public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var enabled: Bool
        public var conditions: [Datadog.ApplicationSecurityWafExclusionFilterCondition]?
        public var inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput]?
        public var ipList: [String]?
        public var onMatch: String?
        public var parameters: [String]?
        public var pathGlob: String?
        public var rulesTarget: [Datadog.ApplicationSecurityWafExclusionFilterRulesTarget]?
        public var scope: [Datadog.ApplicationSecurityWafExclusionFilterScope]?

        public init(
            description: String,
            enabled: Bool,
            conditions: [Datadog.ApplicationSecurityWafExclusionFilterCondition]? = nil,
            inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput]? = nil,
            ipList: [String]? = nil,
            onMatch: String? = nil,
            parameters: [String]? = nil,
            pathGlob: String? = nil,
            rulesTarget: [Datadog.ApplicationSecurityWafExclusionFilterRulesTarget]? = nil,
            scope: [Datadog.ApplicationSecurityWafExclusionFilterScope]? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.conditions = conditions
            self.inputs = inputs
            self.ipList = ipList
            self.onMatch = onMatch
            self.parameters = parameters
            self.pathGlob = pathGlob
            self.rulesTarget = rulesTarget
            self.scope = scope
        }
    }
}
