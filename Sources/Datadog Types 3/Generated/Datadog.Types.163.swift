public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditObservationCountsV2: Hashable, Sendable, JSON.Coded {
        public var invalid: Int64
        public var total: Int64
        public var validImmature: Int64
        public var validMature: Int64

        public init(invalid: Int64, total: Int64, validImmature: Int64, validMature: Int64) {
            self.invalid = invalid
            self.total = total
            self.validImmature = validImmature
            self.validMature = validMature
        }
    }
}
