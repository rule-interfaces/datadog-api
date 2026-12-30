public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDuration: Hashable, Sendable, JSON.Coded {
        public var hasDuration: Bool?
        public var value: Int64?

        public init(hasDuration: Bool? = nil, value: Int64? = nil) {
            self.hasDuration = hasDuration
            self.value = value
        }
    }
}
