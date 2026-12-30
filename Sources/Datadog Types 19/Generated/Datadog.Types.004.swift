public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RetentionFilterCreateAttributes
        public let type: Datadog.RetentionFilterCreateData.TypeValue

        public init(attributes: Datadog.RetentionFilterCreateAttributes) {
            self.attributes = attributes
            self.type = .apmRetentionFilter
        }

        private init(attributes: Datadog.RetentionFilterCreateAttributes, type: Datadog.RetentionFilterCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RetentionFilterCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmRetentionFilter = "apm_retention_filter"
    }
}
