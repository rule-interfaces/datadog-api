public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardConfidenceThreshold: Hashable, Sendable, JSON.Coded {
        public var flaggingGlobal: Double?
        @Rest
        public var additional: [String: Double]

        public init(flaggingGlobal: Double? = nil, additional: [String: Double] = [:]) {
            self.flaggingGlobal = flaggingGlobal
            self.additional = additional
        }
    }
}
