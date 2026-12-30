import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var kind: String?
        public var name: String?
        public var namespace: String?
        public var owner: String?
        public var properties: JSON?
        public var tags: [String]?

        public init(
            apiVersion: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            owner: String? = nil,
            properties: JSON? = nil,
            tags: [String]? = nil
        ) {
            self.apiVersion = apiVersion
            self.description = description
            self.displayName = displayName
            self.kind = kind
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.properties = properties
            self.tags = tags
        }
    }
}
