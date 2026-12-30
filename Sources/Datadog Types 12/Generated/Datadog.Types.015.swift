public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsUpdateTenantBasedHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes
        public let type: Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData.TypeValue

        public init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes) {
            self.attributes = attributes
            self.type = .tenantBasedHandle
        }

        private init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleAttributes, type: Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tenantBasedHandle = "tenant-based-handle"
    }
}
