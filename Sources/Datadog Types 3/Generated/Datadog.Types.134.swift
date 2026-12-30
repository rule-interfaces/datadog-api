public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationAttributes: Hashable, Sendable, JSON.Coded {
        public var domainId: String?
        public var domainName: String?

        public init(domainId: String? = nil, domainName: String? = nil) {
            self.domainId = domainId
            self.domainName = domainName
        }
    }
}
