public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UsageQuotaUpdateAttributes
        public var id: String
        public let type: Datadog.UsageQuotaUpdateData.TypeValue

        public init(attributes: Datadog.UsageQuotaUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .quotas
        }

        private init(attributes: Datadog.UsageQuotaUpdateAttributes, id: String, type: Datadog.UsageQuotaUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UsageQuotaUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageQuotaUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quotas
    }
}
