public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaCategoryMapper: Hashable, Sendable, JSON.Coded {
        public var categories: [Datadog.LogsSchemaCategoryMapperCategory]
        public var name: String
        public var targets: Datadog.LogsSchemaCategoryMapperTargets
        public let type: Datadog.LogsSchemaCategoryMapper.TypeValue
        public var fallback: Datadog.LogsSchemaCategoryMapperFallback?

        public init(categories: [Datadog.LogsSchemaCategoryMapperCategory], name: String, targets: Datadog.LogsSchemaCategoryMapperTargets, fallback: Datadog.LogsSchemaCategoryMapperFallback? = nil) {
            self.categories = categories
            self.name = name
            self.targets = targets
            self.fallback = fallback
            self.type = .schemaCategoryMapper
        }

        private init(
            categories: [Datadog.LogsSchemaCategoryMapperCategory],
            name: String,
            targets: Datadog.LogsSchemaCategoryMapperTargets,
            type: Datadog.LogsSchemaCategoryMapper.TypeValue,
            fallback: Datadog.LogsSchemaCategoryMapperFallback?
        ) {
            self.categories = categories
            self.name = name
            self.targets = targets
            self.type = type
            self.fallback = fallback
        }
    }
}

extension Datadog.LogsSchemaCategoryMapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsSchemaCategoryMapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schemaCategoryMapper = "schema-category-mapper"
    }
}
