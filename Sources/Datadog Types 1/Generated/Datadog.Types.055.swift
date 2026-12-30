public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scopes: [String]?

        public init(name: String, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveFlagSuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var apply: Bool?
        public var comment: String?

        public init(apply: Bool? = nil, comment: String? = nil) {
            self.apply = apply
            self.comment = comment
        }
    }
}
