public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scopes: [String]?

        public init(name: String? = nil, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogsResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
