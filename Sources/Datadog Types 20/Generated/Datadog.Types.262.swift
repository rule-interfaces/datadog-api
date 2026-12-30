public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsConfig: Hashable, Sendable, JSON.Coded {
        public var lambdaForwarder: Datadog.AWSLambdaForwarderConfig?

        public init(lambdaForwarder: Datadog.AWSLambdaForwarderConfig? = nil) {
            self.lambdaForwarder = lambdaForwarder
        }
    }
}
