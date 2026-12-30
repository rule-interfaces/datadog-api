public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionLimit: Hashable, Sendable, JSON.Coded {
        public var count: Int32

        public init(count: Int32) {
            self.count = count
        }
    }
}
