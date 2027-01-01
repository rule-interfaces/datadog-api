import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomConnectionAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("onPremRunner")
        public var onPremRunner: Datadog.CustomConnectionAttributesOnPremRunner?

        public init(name: String? = nil, onPremRunner: Datadog.CustomConnectionAttributesOnPremRunner? = nil) {
            self.name = name
            self.onPremRunner = onPremRunner
        }
    }
}
