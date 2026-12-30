public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsTestVersionData?

        public init(data: Datadog.SyntheticsTestVersionData? = nil) {
            self.data = data
        }
    }
}
