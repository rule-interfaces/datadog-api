public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsOnDemandHotspotsScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsOnDemandHotspotsScalarResponseData

        public init(data: Datadog.CommitmentsOnDemandHotspotsScalarResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsSavingsScalarResponseData

        public init(data: Datadog.CommitmentsSavingsScalarResponseData) {
            self.data = data
        }
    }
}
