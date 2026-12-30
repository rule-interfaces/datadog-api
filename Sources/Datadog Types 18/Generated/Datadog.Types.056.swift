public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRetentionFilterCreateAttributes
        public let type: Datadog.RUMRetentionFilterCreateData.TypeValue

        public init(attributes: Datadog.RUMRetentionFilterCreateAttributes) {
            self.attributes = attributes
            self.type = .retentionFilters
        }

        private init(attributes: Datadog.RUMRetentionFilterCreateAttributes, type: Datadog.RUMRetentionFilterCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMRetentionFilterCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionFilterCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionFilters = "retention_filters"
    }
}
