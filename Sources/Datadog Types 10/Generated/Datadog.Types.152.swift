public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkRequirement: Hashable, Sendable, JSON.Coded {
        public var controls: [Datadog.CustomFrameworkControl]
        public var name: String

        public init(controls: [Datadog.CustomFrameworkControl], name: String) {
            self.controls = controls
            self.name = name
        }
    }
}
