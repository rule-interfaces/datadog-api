import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationRelationships: Hashable, Sendable, JSON.Coded {
        @Named("fromEntity")
        public var fromEntity: Datadog.RelationToEntity?
        @Named("toEntity")
        public var toEntity: Datadog.RelationToEntity?

        public init(fromEntity: Datadog.RelationToEntity? = nil, toEntity: Datadog.RelationToEntity? = nil) {
            self.fromEntity = fromEntity
            self.toEntity = toEntity
        }
    }
}
