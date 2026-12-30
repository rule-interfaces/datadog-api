public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedAccount: Hashable, Sendable, JSON.Coded {
        public var errorCount: Int64
        public var id: String
        public var segmentIds: [String]
        public var name: String?

        public init(errorCount: Int64, id: String, segmentIds: [String], name: String? = nil) {
            self.errorCount = errorCount
            self.id = id
            self.segmentIds = segmentIds
            self.name = name
        }
    }
}
