public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRetentionQuotaConfigAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMRetentionQuotaConfigData.TypeValue

        public init(attributes: Datadog.RUMRetentionQuotaConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rumQuotaConfig
        }

        private init(attributes: Datadog.RUMRetentionQuotaConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMRetentionQuotaConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRetentionQuotaConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionQuotaConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumQuotaConfig = "rum_quota_config"
    }
}
