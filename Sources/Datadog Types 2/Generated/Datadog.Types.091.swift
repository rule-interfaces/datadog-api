import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityMeta: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        @Named("ingestionSource")
        public var ingestionSource: String?
        @Named("modifiedAt")
        public var modifiedAt: String?
        public var origin: String?

        public init(createdAt: String? = nil, ingestionSource: String? = nil, modifiedAt: String? = nil, origin: String? = nil) {
            self.createdAt = createdAt
            self.ingestionSource = ingestionSource
            self.modifiedAt = modifiedAt
            self.origin = origin
        }
    }
}
