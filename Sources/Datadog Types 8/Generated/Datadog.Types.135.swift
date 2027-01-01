public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestOptionsSchedulingTimeframe: Hashable, Sendable, JSON.Coded {
        public var day: Int32
        public var from: String
        public var to: String

        public init(day: Int32, from: String, to: String) {
            self.day = day
            self.from = from
            self.to = to
        }
    }
}
