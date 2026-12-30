public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterWithoutAttributes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RetentionFilterWithoutAttributes.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .apmRetentionFilter
        }

        private init(id: String, type: Datadog.RetentionFilterWithoutAttributes.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RetentionFilterWithoutAttributes.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterWithoutAttributes {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmRetentionFilter = "apm_retention_filter"
    }
}
