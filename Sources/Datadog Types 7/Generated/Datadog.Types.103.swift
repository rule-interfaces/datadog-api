public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleDataAttributes: Hashable, Sendable, JSON.Coded {
        public var maxResponders: Int64?
        public var name: String?
        public var tags: [String]?
        public var timeZone: String?

        public init(maxResponders: Int64? = nil, name: String? = nil, tags: [String]? = nil, timeZone: String? = nil) {
            self.maxResponders = maxResponders
            self.name = name
            self.tags = tags
            self.timeZone = timeZone
        }
    }
}
