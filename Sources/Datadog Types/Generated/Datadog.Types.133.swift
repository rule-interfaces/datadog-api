import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var components: [Datadog.ComponentGrid]?
        public var description: String?
        public var favorite: Bool?
        public var name: String?
        public var queries: [Datadog.Query]?
        @Named("rootInstanceName")
        public var rootInstanceName: String?
        public var tags: [String]?

        public init(
            components: [Datadog.ComponentGrid]? = nil,
            description: String? = nil,
            favorite: Bool? = nil,
            name: String? = nil,
            queries: [Datadog.Query]? = nil,
            rootInstanceName: String? = nil,
            tags: [String]? = nil
        ) {
            self.components = components
            self.description = description
            self.favorite = favorite
            self.name = name
            self.queries = queries
            self.rootInstanceName = rootInstanceName
            self.tags = tags
        }
    }
}
