public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STIXIngestResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var accepted: Int64
        public var invalid: Int64
        public var unsupported: Int64

        public init(accepted: Int64, invalid: Int64, unsupported: Int64) {
            self.accepted = accepted
            self.invalid = invalid
            self.unsupported = unsupported
        }
    }
}
