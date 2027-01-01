import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KindMetadata: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        @Named("modifiedAt")
        public var modifiedAt: String?

        public init(createdAt: String? = nil, modifiedAt: String? = nil) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}
