public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleAuthor: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleAuthorAttributes
        public var id: String
        public let type: Datadog.ReportScheduleAuthor.TypeValue

        public init(attributes: Datadog.ReportScheduleAuthorAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(attributes: Datadog.ReportScheduleAuthorAttributes, id: String, type: Datadog.ReportScheduleAuthor.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ReportScheduleAuthor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleAuthor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
