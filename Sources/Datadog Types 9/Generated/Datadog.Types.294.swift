public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserJourneySearchTarget: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var end: String?
        public var start: String?
        public var value: String?

        public init(type: String, end: String? = nil, start: String? = nil, value: String? = nil) {
            self.type = type
            self.end = end
            self.start = start
            self.value = value
        }
    }
}
