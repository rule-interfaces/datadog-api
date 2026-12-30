import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostFacetAttributes: Hashable, Sendable, JSON.Coded {
        public var bounded: Bool
        public var bundled: Bool
        @Named("bundledAndUsed")
        public var bundledAndUsed: Bool
        @Named("defaultValues")
        public var defaultValues: [String]
        public var description: String
        public var editable: Bool
        @Named("facetType")
        public var facetType: String
        public var groups: [String]
        public var name: String
        public var path: String
        public var source: String
        public var type: String
        public var values: [String]

        public init(
            bounded: Bool,
            bundled: Bool,
            bundledAndUsed: Bool,
            defaultValues: [String],
            description: String,
            editable: Bool,
            facetType: String,
            groups: [String],
            name: String,
            path: String,
            source: String,
            type: String,
            values: [String]
        ) {
            self.bounded = bounded
            self.bundled = bundled
            self.bundledAndUsed = bundledAndUsed
            self.defaultValues = defaultValues
            self.description = description
            self.editable = editable
            self.facetType = facetType
            self.groups = groups
            self.name = name
            self.path = path
            self.source = source
            self.type = type
            self.values = values
        }
    }
}
