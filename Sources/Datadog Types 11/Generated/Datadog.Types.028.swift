public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentConfigurationPatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentConfigurationPatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentConfigurationPatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentConfigurationPatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .incidentsConfigurations
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentConfigurationPatchDataRequest.TypeValue, attributes: Datadog.IncidentConfigurationPatchDataAttributesRequest?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentConfigurationPatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentConfigurationPatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsConfigurations = "incidents_configurations"
    }
}
