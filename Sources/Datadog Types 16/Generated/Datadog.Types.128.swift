public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchByVersionRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var changeFailure: Bool
        public var env: String
        public var service: String
        public var version: String
        public var remediation: Datadog.DORADeploymentPatchByVersionRemediation?

        public init(changeFailure: Bool, env: String, service: String, version: String, remediation: Datadog.DORADeploymentPatchByVersionRemediation? = nil) {
            self.changeFailure = changeFailure
            self.env = env
            self.service = service
            self.version = version
            self.remediation = remediation
        }
    }
}
