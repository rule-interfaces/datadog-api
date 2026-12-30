public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseComment: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseCommentAttributes
        public let type: Datadog.CaseComment.TypeValue

        public init(attributes: Datadog.CaseCommentAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseCommentAttributes, type: Datadog.CaseComment.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseComment.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseComment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
