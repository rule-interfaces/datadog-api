public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateComment: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateCommentAttributes
        public let type: Datadog.CaseUpdateComment.TypeValue

        public init(attributes: Datadog.CaseUpdateCommentAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateCommentAttributes, type: Datadog.CaseUpdateComment.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateComment.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateComment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
