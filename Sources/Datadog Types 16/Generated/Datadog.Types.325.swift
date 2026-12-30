public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisFix: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var edits: [Datadog.AnalysisEdit]

        public init(description: String, edits: [Datadog.AnalysisEdit]) {
            self.description = description
            self.edits = edits
        }
    }
}
