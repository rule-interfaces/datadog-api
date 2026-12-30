public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeploymentGateParamsDataAttributes: Hashable, Sendable, JSON.Coded {
        public var env: String
        public var service: String
        public var dryRun: Bool?
        public var identifier: String?

        public init(env: String, service: String, dryRun: Bool? = nil, identifier: String? = nil) {
            self.env = env
            self.service = service
            self.dryRun = dryRun
            self.identifier = identifier
        }
    }
}
