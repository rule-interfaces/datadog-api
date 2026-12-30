public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var enterpriseName: String?
        public var tags: String?

        public init(enterpriseName: String? = nil, tags: String? = nil) {
            self.enterpriseName = enterpriseName
            self.tags = tags
        }
    }
}
