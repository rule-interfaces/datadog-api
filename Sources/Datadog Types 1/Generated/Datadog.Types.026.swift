public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var name: String?
        public var privateActionRunnerEnrollEnabled: Bool?
        public var remoteConfigReadEnabled: Bool?

        public init(category: String? = nil, name: String? = nil, privateActionRunnerEnrollEnabled: Bool? = nil, remoteConfigReadEnabled: Bool? = nil) {
            self.category = category
            self.name = name
            self.privateActionRunnerEnrollEnabled = privateActionRunnerEnrollEnabled
            self.remoteConfigReadEnabled = remoteConfigReadEnabled
        }
    }
}
