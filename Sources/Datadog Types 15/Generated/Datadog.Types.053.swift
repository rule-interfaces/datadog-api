public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UsageQuotaCreateAttributes
        public let type: Datadog.UsageQuotaCreateData.TypeValue

        public init(attributes: Datadog.UsageQuotaCreateAttributes) {
            self.attributes = attributes
            self.type = .quotas
        }

        private init(attributes: Datadog.UsageQuotaCreateAttributes, type: Datadog.UsageQuotaCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UsageQuotaCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageQuotaCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quotas
    }
}
