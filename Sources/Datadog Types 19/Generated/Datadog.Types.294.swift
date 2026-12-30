public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultTurn: Hashable, Sendable, JSON.Coded {
        public var bucketKeys: Datadog.SyntheticsTestResultBucketKeys?
        public var name: String?
        public var reasoning: String?
        public var status: String?
        public var steps: [Datadog.SyntheticsTestResultTurnStep]?
        public var turnFinishedAt: Int64?
        public var turnStartedAt: Int64?

        public init(
            bucketKeys: Datadog.SyntheticsTestResultBucketKeys? = nil,
            name: String? = nil,
            reasoning: String? = nil,
            status: String? = nil,
            steps: [Datadog.SyntheticsTestResultTurnStep]? = nil,
            turnFinishedAt: Int64? = nil,
            turnStartedAt: Int64? = nil
        ) {
            self.bucketKeys = bucketKeys
            self.name = name
            self.reasoning = reasoning
            self.status = status
            self.steps = steps
            self.turnFinishedAt = turnFinishedAt
            self.turnStartedAt = turnStartedAt
        }
    }
}
