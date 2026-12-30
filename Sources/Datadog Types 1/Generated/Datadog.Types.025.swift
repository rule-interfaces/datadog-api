public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: String?
        public var privateActionRunnerEnrollEnabled: Bool?
        public var remoteConfigReadEnabled: Bool?

        public init(name: String, category: String? = nil, privateActionRunnerEnrollEnabled: Bool? = nil, remoteConfigReadEnabled: Bool? = nil) {
            self.name = name
            self.category = category
            self.privateActionRunnerEnrollEnabled = privateActionRunnerEnrollEnabled
            self.remoteConfigReadEnabled = remoteConfigReadEnabled
        }
    }
}
