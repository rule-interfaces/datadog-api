public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOReportPostResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var purls: [String]?

        public init(purls: [String]? = nil) {
            self.purls = purls
        }
    }
}
