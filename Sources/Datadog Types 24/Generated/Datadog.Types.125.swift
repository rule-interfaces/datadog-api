public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityDataScannerData

        public init(data: Datadog.ApplicationSecurityDataScannerData) {
            self.data = data
        }
    }
}
