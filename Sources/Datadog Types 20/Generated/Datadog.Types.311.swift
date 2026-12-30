public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisViolation: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var end: Datadog.AnalysisPosition
        public var fixes: [Datadog.AnalysisFix]
        public var message: String
        public var severity: String
        public var start: Datadog.AnalysisPosition

        public init(category: String, end: Datadog.AnalysisPosition, fixes: [Datadog.AnalysisFix], message: String, severity: String, start: Datadog.AnalysisPosition) {
            self.category = category
            self.end = end
            self.fixes = fixes
            self.message = message
            self.severity = severity
            self.start = start
        }
    }
}
