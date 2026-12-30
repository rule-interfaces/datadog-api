import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MicrosoftTeamsTenantBasedHandleResponseData.TypeValue.tenantBasedHandle)
        public let type: Datadog.MicrosoftTeamsTenantBasedHandleResponseData.TypeValue
        public var attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes?
        public var id: String?

        public init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .tenantBasedHandle
        }

        private init(type: Datadog.MicrosoftTeamsTenantBasedHandleResponseData.TypeValue, attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tenantBasedHandle = "tenant-based-handle"
    }
}
