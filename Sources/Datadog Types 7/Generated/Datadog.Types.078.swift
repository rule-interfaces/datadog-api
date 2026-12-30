public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var serviceAccount: Bool
        public var name: String?
        public var title: String?

        public init(email: String, serviceAccount: Bool, name: String? = nil, title: String? = nil) {
            self.email = email
            self.serviceAccount = serviceAccount
            self.name = name
            self.title = title
        }
    }
}
