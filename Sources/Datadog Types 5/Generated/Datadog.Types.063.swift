public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var customTags: String?

        public init(customTags: String? = nil) {
            self.customTags = customTags
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsChannelInfoResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var isPrimary: Bool?
        public var teamId: String?
        public var tenantId: String?

        public init(isPrimary: Bool? = nil, teamId: String? = nil, tenantId: String? = nil) {
            self.isPrimary = isPrimary
            self.teamId = teamId
            self.tenantId = tenantId
        }
    }
}
