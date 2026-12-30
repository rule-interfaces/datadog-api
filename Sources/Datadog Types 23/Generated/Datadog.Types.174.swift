public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var env: String
        public var service: String
        public var configuration: Datadog.DeploymentGatesEvaluationConfiguration?
        public var identifier: String?
        public var primaryTag: String?
        public var version: String?

        public init(env: String, service: String, configuration: Datadog.DeploymentGatesEvaluationConfiguration? = nil, identifier: String? = nil, primaryTag: String? = nil, version: String? = nil) {
            self.env = env
            self.service = service
            self.configuration = configuration
            self.identifier = identifier
            self.primaryTag = primaryTag
            self.version = version
        }
    }
}
