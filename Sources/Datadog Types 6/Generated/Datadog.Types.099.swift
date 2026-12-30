public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipUntaggedFindingsAttributes: Hashable, Sendable, JSON.Coded {
        public var highConfidence: Int64
        public var lowConfidence: Int64
        public var mediumConfidence: Int64
        public var total: Int64

        public init(highConfidence: Int64, lowConfidence: Int64, mediumConfidence: Int64, total: Int64) {
            self.highConfidence = highConfidence
            self.lowConfidence = lowConfidence
            self.mediumConfidence = mediumConfidence
            self.total = total
        }
    }
}
