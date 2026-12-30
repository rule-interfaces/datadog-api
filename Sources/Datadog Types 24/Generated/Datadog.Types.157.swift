public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FlakyTest]?
        public var meta: Datadog.FlakyTestsSearchResponseMeta?

        public init(data: [Datadog.FlakyTest]? = nil, meta: Datadog.FlakyTestsSearchResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
