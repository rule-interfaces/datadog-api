public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserJourneySearchGraphFilter: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var `operator`: String?
        public var target: Datadog.UserJourneySearchTarget?
        public var value: Int64?

        public init(name: String? = nil, operator: String? = nil, target: Datadog.UserJourneySearchTarget? = nil, value: Int64? = nil) {
            self.name = name
            self.`operator` = `operator`
            self.target = target
            self.value = value
        }
    }
}
