public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MicrosoftTeamsTenantBasedHandleRequestAttributes
        public let type: Datadog.MicrosoftTeamsTenantBasedHandleRequestData.TypeValue

        public init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleRequestAttributes) {
            self.attributes = attributes
            self.type = .tenantBasedHandle
        }

        private init(attributes: Datadog.MicrosoftTeamsTenantBasedHandleRequestAttributes, type: Datadog.MicrosoftTeamsTenantBasedHandleRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsTenantBasedHandleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tenantBasedHandle = "tenant-based-handle"
    }
}
