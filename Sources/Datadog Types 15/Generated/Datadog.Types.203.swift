public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLambdaForwarderConfig: Hashable, Sendable, JSON.Coded {
        public var lambdas: [String]?
        public var logSourceConfig: Datadog.AWSLambdaForwarderConfigLogSourceConfig?
        public var sources: [String]?

        public init(lambdas: [String]? = nil, logSourceConfig: Datadog.AWSLambdaForwarderConfigLogSourceConfig? = nil, sources: [String]? = nil) {
            self.lambdas = lambdas
            self.logSourceConfig = logSourceConfig
            self.sources = sources
        }
    }
}
