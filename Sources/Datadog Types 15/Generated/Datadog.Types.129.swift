public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaBulkResultData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UsageQuotaBulkResultAttributes
        public var id: String
        public let type: Datadog.UsageQuotaBulkResultData.TypeValue

        public init(attributes: Datadog.UsageQuotaBulkResultAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .quotas
        }

        private init(attributes: Datadog.UsageQuotaBulkResultAttributes, id: String, type: Datadog.UsageQuotaBulkResultData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UsageQuotaBulkResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageQuotaBulkResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quotas
    }
}
