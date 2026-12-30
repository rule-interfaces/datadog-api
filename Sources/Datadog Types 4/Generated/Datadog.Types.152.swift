public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationInclude: Hashable, Sendable, JSON.Coded {
        public var userData: Bool?

        public init(userData: Bool? = nil) {
            self.userData = userData
        }
    }
}
