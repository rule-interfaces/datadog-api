public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineGrokParserRules: Hashable, Sendable, JSON.Coded {
        public var matchRules: String
        public var supportRules: String?

        public init(matchRules: String, supportRules: String? = nil) {
            self.matchRules = matchRules
            self.supportRules = supportRules
        }
    }
}
