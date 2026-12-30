public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitHubAccountUpdateRequestRepository: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String

        public init(enabled: Bool, name: String) {
            self.enabled = enabled
            self.name = name
        }
    }
}
