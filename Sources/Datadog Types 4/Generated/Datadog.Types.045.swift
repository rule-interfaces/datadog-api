public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraAccountsMeta: Hashable, Sendable, JSON.Coded {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        public var name: String?

        public init(fields: JSON? = nil, name: String? = nil) {
            self.fields = fields
            self.name = name
        }
    }
}
