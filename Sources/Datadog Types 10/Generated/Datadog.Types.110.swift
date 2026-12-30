public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var changeFailure: Bool?
        public var remediation: Datadog.DORADeploymentPatchRemediation?

        public init(changeFailure: Bool? = nil, remediation: Datadog.DORADeploymentPatchRemediation? = nil) {
            self.changeFailure = changeFailure
            self.remediation = remediation
        }
    }
}
