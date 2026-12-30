import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParamsElementUserLocator: Hashable, Sendable, JSON.Coded {
        @Named("failTestOnCannotLocate")
        public var failTestOnCannotLocate: Bool?
        public var values: [Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems]?

        public init(failTestOnCannotLocate: Bool? = nil, values: [Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems]? = nil) {
            self.failTestOnCannotLocate = failTestOnCannotLocate
            self.values = values
        }
    }
}
