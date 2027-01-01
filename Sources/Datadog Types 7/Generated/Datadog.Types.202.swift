import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityMetadata: Hashable, Sendable, JSON.Coded {
        public var environments: [String]
        @Named("mitreTactics")
        public var mitreTactics: [String]
        @Named("mitreTechniques")
        public var mitreTechniques: [String]
        public var services: [String]
        public var sources: [String]
        @Named("accountID")
        public var accountId: String?
        @Named("projectID")
        public var projectId: String?
        @Named("subscriptionID")
        public var subscriptionId: String?

        public init(
            environments: [String],
            mitreTactics: [String],
            mitreTechniques: [String],
            services: [String],
            sources: [String],
            accountId: String? = nil,
            projectId: String? = nil,
            subscriptionId: String? = nil
        ) {
            self.environments = environments
            self.mitreTactics = mitreTactics
            self.mitreTechniques = mitreTechniques
            self.services = services
            self.sources = sources
            self.accountId = accountId
            self.projectId = projectId
            self.subscriptionId = subscriptionId
        }
    }
}
