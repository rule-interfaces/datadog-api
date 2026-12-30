public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInterfaceTagsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ListTagsResponseDataAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.ListTagsResponseDataAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
