public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var bySource: [Datadog.DeviceTagsBySource]?
        public var tags: [String]?

        public init(bySource: [Datadog.DeviceTagsBySource]? = nil, tags: [String]? = nil) {
            self.bySource = bySource
            self.tags = tags
        }
    }
}
