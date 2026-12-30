public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterAll: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RetentionFilterAllAttributes
        public var id: String
        public let type: Datadog.RetentionFilterAll.TypeValue

        public init(attributes: Datadog.RetentionFilterAllAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .apmRetentionFilter
        }

        private init(attributes: Datadog.RetentionFilterAllAttributes, id: String, type: Datadog.RetentionFilterAll.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RetentionFilterAll.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterAll {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmRetentionFilter = "apm_retention_filter"
    }
}
