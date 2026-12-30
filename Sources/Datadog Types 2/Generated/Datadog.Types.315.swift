public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAwsSPCommitment: Hashable, Sendable, JSON.Coded {
        public var commitmentId: String
        public var purchaseOption: String
        public var savingsPlanType: String
        public var committedSpendPerHour: Double?
        public var expirationDate: String?
        public var instanceTypeFamily: String?
        public var region: String?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            commitmentId: String,
            purchaseOption: String,
            savingsPlanType: String,
            committedSpendPerHour: Double? = nil,
            expirationDate: String? = nil,
            instanceTypeFamily: String? = nil,
            region: String? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.commitmentId = commitmentId
            self.purchaseOption = purchaseOption
            self.savingsPlanType = savingsPlanType
            self.committedSpendPerHour = committedSpendPerHour
            self.expirationDate = expirationDate
            self.instanceTypeFamily = instanceTypeFamily
            self.region = region
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}
