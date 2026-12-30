public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatDelegatedUserAttributes: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var email: String?
        public var features: [String]?

        public init(displayName: String? = nil, email: String? = nil, features: [String]? = nil) {
            self.displayName = displayName
            self.email = email
            self.features = features
        }
    }
}
