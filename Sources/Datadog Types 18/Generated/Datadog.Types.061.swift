public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaConfigUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRetentionQuotaConfigUpdateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMRetentionQuotaConfigUpdateData.TypeValue

        public init(attributes: Datadog.RUMRetentionQuotaConfigUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rumQuotaConfig
        }

        private init(attributes: Datadog.RUMRetentionQuotaConfigUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMRetentionQuotaConfigUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRetentionQuotaConfigUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionQuotaConfigUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumQuotaConfig = "rum_quota_config"
    }
}
