public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSBOMResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SBOM

        public init(data: Datadog.SBOM) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuppressionVersionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetSuppressionVersionHistoryData?

        public init(data: Datadog.GetSuppressionVersionHistoryData? = nil) {
            self.data = data
        }
    }
}
