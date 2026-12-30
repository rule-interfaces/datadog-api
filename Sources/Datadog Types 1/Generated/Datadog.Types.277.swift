public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardSdsFindingLocation: Hashable, Sendable, JSON.Coded {
        public var endIndexExclusive: Int64
        public var path: String
        public var startIndex: Int64

        public init(endIndexExclusive: Int64, path: String, startIndex: Int64) {
            self.endIndexExclusive = endIndexExclusive
            self.path = path
            self.startIndex = startIndex
        }
    }
}
