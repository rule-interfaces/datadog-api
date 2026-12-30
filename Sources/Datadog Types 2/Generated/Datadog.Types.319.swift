public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsGcpFlexCUDCommitment: Hashable, Sendable, JSON.Coded {
        public var commitmentId: String
        public var committedSpendPerHour: Double?
        public var description: String?
        public var expirationDate: String?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            commitmentId: String,
            committedSpendPerHour: Double? = nil,
            description: String? = nil,
            expirationDate: String? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.commitmentId = commitmentId
            self.committedSpendPerHour = committedSpendPerHour
            self.description = description
            self.expirationDate = expirationDate
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}
