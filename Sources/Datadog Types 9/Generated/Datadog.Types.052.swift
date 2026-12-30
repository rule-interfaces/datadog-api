public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsListResponse: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var lambdas: [Datadog.AWSLogsLambda]?
        public var services: [String]?

        public init(accountId: String? = nil, lambdas: [Datadog.AWSLogsLambda]? = nil, services: [String]? = nil) {
            self.accountId = accountId
            self.lambdas = lambdas
            self.services = services
        }
    }
}
