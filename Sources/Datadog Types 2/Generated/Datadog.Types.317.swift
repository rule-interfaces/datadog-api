public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAzureComputeSPCommitment: Hashable, Sendable, JSON.Coded {
        public var benefitName: String
        public var commitmentId: String
        public var status: Datadog.CommitmentsAzureComputeSPCommitment.Status
        public var committedSpendPerHour: Double?
        public var expirationDate: String?
        public var savingsPlanType: String?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            benefitName: String,
            commitmentId: String,
            status: Datadog.CommitmentsAzureComputeSPCommitment.Status,
            committedSpendPerHour: Double? = nil,
            expirationDate: String? = nil,
            savingsPlanType: String? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.benefitName = benefitName
            self.commitmentId = commitmentId
            self.status = status
            self.committedSpendPerHour = committedSpendPerHour
            self.expirationDate = expirationDate
            self.savingsPlanType = savingsPlanType
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}

extension Datadog.CommitmentsAzureComputeSPCommitment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsAzureComputeSPCommitment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}
