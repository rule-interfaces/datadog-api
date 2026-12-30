import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionQueryProperties: Hashable, Sendable, JSON.Coded {
        public var spec: Datadog.ActionQuerySpec
        public var condition: Datadog.ActionQueryCondition?
        @Named("debounceInMs")
        public var debounceInMs: Datadog.ActionQueryDebounceInMs?
        @Named("mockedOutputs")
        public var mockedOutputs: Datadog.ActionQueryMockedOutputs?
        @Named("onlyTriggerManually")
        public var onlyTriggerManually: Datadog.ActionQueryOnlyTriggerManually?
        public var outputs: String?
        @Named("pollingIntervalInMs")
        public var pollingIntervalInMs: Datadog.ActionQueryPollingIntervalInMs?
        @Named("requiresConfirmation")
        public var requiresConfirmation: Datadog.ActionQueryRequiresConfirmation?
        @Named("showToastOnError")
        public var showToastOnError: Datadog.ActionQueryShowToastOnError?

        public init(
            spec: Datadog.ActionQuerySpec,
            condition: Datadog.ActionQueryCondition? = nil,
            debounceInMs: Datadog.ActionQueryDebounceInMs? = nil,
            mockedOutputs: Datadog.ActionQueryMockedOutputs? = nil,
            onlyTriggerManually: Datadog.ActionQueryOnlyTriggerManually? = nil,
            outputs: String? = nil,
            pollingIntervalInMs: Datadog.ActionQueryPollingIntervalInMs? = nil,
            requiresConfirmation: Datadog.ActionQueryRequiresConfirmation? = nil,
            showToastOnError: Datadog.ActionQueryShowToastOnError? = nil
        ) {
            self.spec = spec
            self.condition = condition
            self.debounceInMs = debounceInMs
            self.mockedOutputs = mockedOutputs
            self.onlyTriggerManually = onlyTriggerManually
            self.outputs = outputs
            self.pollingIntervalInMs = pollingIntervalInMs
            self.requiresConfirmation = requiresConfirmation
            self.showToastOnError = showToastOnError
        }
    }
}
