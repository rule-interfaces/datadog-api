public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityCvss: Hashable, Sendable, JSON.Coded {
        public var base: Datadog.CVSS
        public var datadog: Datadog.CVSS

        public init(base: Datadog.CVSS, datadog: Datadog.CVSS) {
            self.base = base
            self.datadog = datadog
        }
    }
}
