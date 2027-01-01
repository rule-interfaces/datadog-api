public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariableTOTPParameters: Hashable, Sendable, JSON.Coded {
        public var digits: Int32?
        public var refreshInterval: Int32?

        public init(digits: Int32? = nil, refreshInterval: Int32? = nil) {
            self.digits = digits
            self.refreshInterval = refreshInterval
        }
    }
}
