import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("securityTrigger")
        public var securityTrigger: Datadog.SecurityTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(securityTrigger: Datadog.SecurityTrigger, startStepNames: [String]? = nil) {
            self.securityTrigger = securityTrigger
            self.startStepNames = startStepNames
        }
    }
}
