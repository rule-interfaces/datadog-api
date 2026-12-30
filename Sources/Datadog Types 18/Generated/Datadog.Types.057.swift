public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRetentionFilterUpdateAttributes
        public var id: String
        public let type: Datadog.RUMRetentionFilterUpdateData.TypeValue

        public init(attributes: Datadog.RUMRetentionFilterUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .retentionFilters
        }

        private init(attributes: Datadog.RUMRetentionFilterUpdateAttributes, id: String, type: Datadog.RUMRetentionFilterUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRetentionFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionFilters = "retention_filters"
    }
}
