public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesBitsDeploymentAnalysisRuleOptions: Hashable, Sendable, JSON.Coded {
        public var duration: Int64?

        public init(duration: Int64? = nil) {
            self.duration = duration
        }
    }
}
