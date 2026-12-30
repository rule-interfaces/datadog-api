import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleInfoResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData.TypeValue.msTeamsTenantBasedHandleInfo)
        public let type: Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData.TypeValue
        public var attributes: Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .msTeamsTenantBasedHandleInfo
        }

        private init(type: Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData.TypeValue, attributes: Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case msTeamsTenantBasedHandleInfo = "ms-teams-tenant-based-handle-info"
    }
}
