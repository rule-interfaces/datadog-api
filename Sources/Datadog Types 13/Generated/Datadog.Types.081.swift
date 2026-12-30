public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMGeoIPProcessingData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMGeoIPProcessingAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMGeoIPProcessingData.TypeValue

        public init(attributes: Datadog.RUMGeoIPProcessingAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rumGeoipProcessing
        }

        private init(attributes: Datadog.RUMGeoIPProcessingAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMGeoIPProcessingData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMGeoIPProcessingData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMGeoIPProcessingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumGeoipProcessing = "rum_geoip_processing"
    }
}
