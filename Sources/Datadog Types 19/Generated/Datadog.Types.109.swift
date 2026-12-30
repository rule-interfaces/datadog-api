public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilter: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RetentionFilterAttributes
        public var id: String
        public let type: Datadog.RetentionFilter.TypeValue

        public init(attributes: Datadog.RetentionFilterAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .apmRetentionFilter
        }

        private init(attributes: Datadog.RetentionFilterAttributes, id: String, type: Datadog.RetentionFilter.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RetentionFilter.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmRetentionFilter = "apm_retention_filter"
    }
}
