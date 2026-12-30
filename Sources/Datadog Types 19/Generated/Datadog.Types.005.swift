public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RetentionFilterUpdateAttributes
        public var id: String
        public let type: Datadog.RetentionFilterUpdateData.TypeValue

        public init(attributes: Datadog.RetentionFilterUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .apmRetentionFilter
        }

        private init(attributes: Datadog.RetentionFilterUpdateAttributes, id: String, type: Datadog.RetentionFilterUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RetentionFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmRetentionFilter = "apm_retention_filter"
    }
}
