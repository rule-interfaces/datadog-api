public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UsageQuotaResponseAttributes
        public var id: String
        public let type: Datadog.UsageQuotaResponseData.TypeValue

        public init(attributes: Datadog.UsageQuotaResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .quotas
        }

        private init(attributes: Datadog.UsageQuotaResponseAttributes, id: String, type: Datadog.UsageQuotaResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UsageQuotaResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageQuotaResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quotas
    }
}
