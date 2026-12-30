public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssuesSearchRequestDataAttributes
        public let type: Datadog.IssuesSearchRequestData.TypeValue

        public init(attributes: Datadog.IssuesSearchRequestDataAttributes) {
            self.attributes = attributes
            self.type = .searchRequest
        }

        private init(attributes: Datadog.IssuesSearchRequestDataAttributes, type: Datadog.IssuesSearchRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IssuesSearchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssuesSearchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchRequest = "search_request"
    }
}
