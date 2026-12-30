public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapTarget: Hashable, Sendable, JSON.Coded {
        public var end: String
        public var start: String

        public init(end: String, start: String) {
            self.end = end
            self.start = start
        }
    }
}
