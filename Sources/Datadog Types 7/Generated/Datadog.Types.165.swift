public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Repo: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var provider: String?

        public init(name: String, url: String, provider: String? = nil) {
            self.name = name
            self.url = url
            self.provider = provider
        }
    }
}
