public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueLinkData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraIssueLinkAttributes
        public let type: Datadog.JiraIssueLinkData.TypeValue

        public init(attributes: Datadog.JiraIssueLinkAttributes) {
            self.attributes = attributes
            self.type = .issues
        }

        private init(attributes: Datadog.JiraIssueLinkAttributes, type: Datadog.JiraIssueLinkData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.JiraIssueLinkData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JiraIssueLinkData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issues
    }
}
