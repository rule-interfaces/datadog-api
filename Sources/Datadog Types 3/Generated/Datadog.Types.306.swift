public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneralInvestigationAttributesWithTimeBounds: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var endTime: Int64
        public var startTime: Int64
        public var tags: [String]?

        public init(description: String, endTime: Int64, startTime: Int64, tags: [String]? = nil) {
            self.description = description
            self.endTime = endTime
            self.startTime = startTime
            self.tags = tags
        }
    }
}
