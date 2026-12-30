public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedSegment: Hashable, Sendable, JSON.Coded {
        public var distinctCount: Int64
        public var errorCount: Int64
        public var id: String
        public var name: String

        public init(distinctCount: Int64, errorCount: Int64, id: String, name: String) {
            self.distinctCount = distinctCount
            self.errorCount = errorCount
            self.id = id
            self.name = name
        }
    }
}
