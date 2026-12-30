public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceTagsBySource: Hashable, Sendable, JSON.Coded {
        public var source: String?
        public var tags: [String]?

        public init(source: String? = nil, tags: [String]? = nil) {
            self.source = source
            self.tags = tags
        }
    }
}
