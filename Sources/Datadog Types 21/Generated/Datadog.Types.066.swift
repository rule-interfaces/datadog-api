public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabRunData

        public init(data: Datadog.ModelLabRunData) {
            self.data = data
        }
    }
}
