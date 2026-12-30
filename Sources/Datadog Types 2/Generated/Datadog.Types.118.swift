public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateEvaluationPage: Hashable, Sendable, JSON.Coded {
        public var size: Int64
        public var nextCursor: String?

        public init(size: Int64, nextCursor: String? = nil) {
            self.size = size
            self.nextCursor = nextCursor
        }
    }
}
