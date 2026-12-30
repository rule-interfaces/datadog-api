public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBuilderListTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TagData]?

        public init(data: [Datadog.TagData]? = nil) {
            self.data = data
        }
    }
}
