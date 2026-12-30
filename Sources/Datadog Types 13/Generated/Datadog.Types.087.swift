public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfig: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMArchiveConfigAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMArchiveConfig.TypeValue

        public init(attributes: Datadog.RUMArchiveConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rumArchiveConfig
        }

        private init(attributes: Datadog.RUMArchiveConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMArchiveConfig.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMArchiveConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMArchiveConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumArchiveConfig = "rum_archive_config"
    }
}
