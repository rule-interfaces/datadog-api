public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCloseInactiveCases: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxInactiveTimeInSecs: Int64?

        public init(enabled: Bool? = nil, maxInactiveTimeInSecs: Int64? = nil) {
            self.enabled = enabled
            self.maxInactiveTimeInSecs = maxInactiveTimeInSecs
        }
    }
}
