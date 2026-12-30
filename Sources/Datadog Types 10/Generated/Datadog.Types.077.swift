public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseLink: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseLinkAttributes
        public var id: String
        public let type: Datadog.CaseLink.TypeValue

        public init(attributes: Datadog.CaseLinkAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .link
        }

        private init(attributes: Datadog.CaseLinkAttributes, id: String, type: Datadog.CaseLink.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CaseLink.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case link
    }
}
