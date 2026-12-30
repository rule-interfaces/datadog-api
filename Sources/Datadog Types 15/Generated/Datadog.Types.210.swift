public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRestrictions: Hashable, Sendable, JSON.Coded {
        public var restrictions: [Datadog.TimeRestriction]
        public var timeZone: String

        public init(restrictions: [Datadog.TimeRestriction], timeZone: String) {
            self.restrictions = restrictions
            self.timeZone = timeZone
        }
    }
}
