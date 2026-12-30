public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsStopBanditV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var servedVariantKey: String

        public init(servedVariantKey: String) {
            self.servedVariantKey = servedVariantKey
        }
    }
}
