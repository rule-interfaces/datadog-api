public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RUMExclusionFilterData.TypeValue
        public var attributes: Datadog.RUMExclusionFilterAttributes?
        public var meta: Datadog.RUMExclusionFilterMeta?

        public init(id: String, attributes: Datadog.RUMExclusionFilterAttributes? = nil, meta: Datadog.RUMExclusionFilterMeta? = nil) {
            self.id = id
            self.attributes = attributes
            self.meta = meta
            self.type = .exclusionFilters
        }

        private init(id: String, type: Datadog.RUMExclusionFilterData.TypeValue, attributes: Datadog.RUMExclusionFilterAttributes?, meta: Datadog.RUMExclusionFilterMeta?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.meta = meta
        }
    }
}

extension Datadog.RUMExclusionFilterData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMExclusionFilterData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilters = "exclusion_filters"
    }
}
