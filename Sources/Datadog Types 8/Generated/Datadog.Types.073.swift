public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct TagRuleScoreAttributes: Hashable, Sendable, JSON.Coded {
        public var tsEnd: Int64
        public var tsStart: Int64
        public var version: Int64
        public var score: Double?

        public init(tsEnd: Int64, tsStart: Int64, version: Int64, score: Double? = nil) {
            self.tsEnd = tsEnd
            self.tsStart = tsStart
            self.version = version
            self.score = score
        }
    }
}
