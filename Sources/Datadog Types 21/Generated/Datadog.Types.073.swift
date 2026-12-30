public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListTagsResponseData?

        public init(data: Datadog.ListTagsResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInterfaceTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListInterfaceTagsResponseData?

        public init(data: Datadog.ListInterfaceTagsResponseData? = nil) {
            self.data = data
        }
    }
}
