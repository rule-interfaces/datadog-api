public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AstNode: Hashable, Sendable, JSON.Coded {
        public var astType: String
        public var end: Datadog.AnalysisPosition
        public var start: Datadog.AnalysisPosition
        public var children: [Datadog.AstNode]?
        public var fieldName: String?

        public init(astType: String, end: Datadog.AnalysisPosition, start: Datadog.AnalysisPosition, children: [Datadog.AstNode]? = nil, fieldName: String? = nil) {
            self.astType = astType
            self.end = end
            self.start = start
            self.children = children
            self.fieldName = fieldName
        }
    }
}
