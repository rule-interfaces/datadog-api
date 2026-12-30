import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RUMRetentionFilterData.TypeValue.retentionFilters)
        public let type: Datadog.RUMRetentionFilterData.TypeValue
        public var attributes: Datadog.RUMRetentionFilterAttributes?
        public var id: String?
        public var meta: Datadog.RUMRetentionFilterMeta?

        public init(attributes: Datadog.RUMRetentionFilterAttributes? = nil, id: String? = nil, meta: Datadog.RUMRetentionFilterMeta? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .retentionFilters
        }

        private init(type: Datadog.RUMRetentionFilterData.TypeValue, attributes: Datadog.RUMRetentionFilterAttributes?, id: String?, meta: Datadog.RUMRetentionFilterMeta?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.meta = meta
        }
    }
}

extension Datadog.RUMRetentionFilterData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionFilterData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionFilters = "retention_filters"
    }
}
