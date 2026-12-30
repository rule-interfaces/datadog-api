import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppsResponseDataItemsAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var favorite: Bool?
        public var name: String?
        @Named("selfService")
        public var selfService: Bool?
        public var tags: [String]?

        public init(description: String? = nil, favorite: Bool? = nil, name: String? = nil, selfService: Bool? = nil, tags: [String]? = nil) {
            self.description = description
            self.favorite = favorite
            self.name = name
            self.selfService = selfService
            self.tags = tags
        }
    }
}
