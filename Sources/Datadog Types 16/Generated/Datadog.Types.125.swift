public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemVariantAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var rumSteps: [Datadog.DemRumStep]
        public var filter: String?

        public init(name: String, rumSteps: [Datadog.DemRumStep], filter: String? = nil) {
            self.name = name
            self.rumSteps = rumSteps
            self.filter = filter
        }
    }
}
