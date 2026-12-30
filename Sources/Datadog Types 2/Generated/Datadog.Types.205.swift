public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleOptionsFaultyDeploymentDetection: Hashable, Sendable, JSON.Coded {
        public var allowedResources: [String]?
        public var duration: Int64?
        public var excludedResources: [String]?

        public init(allowedResources: [String]? = nil, duration: Int64? = nil, excludedResources: [String]? = nil) {
            self.allowedResources = allowedResources
            self.duration = duration
            self.excludedResources = excludedResources
        }
    }
}
