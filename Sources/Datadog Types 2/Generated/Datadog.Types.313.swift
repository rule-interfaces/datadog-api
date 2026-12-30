public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAwsRDSRICommitment: Hashable, Sendable, JSON.Coded {
        public var commitmentId: String
        public var databaseEngine: String
        public var instanceType: String
        public var purchaseOption: String
        public var region: String
        public var expirationDate: String?
        public var isMultiAz: Bool?
        public var numberOfNfus: Double?
        public var numberOfReservations: Double?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            commitmentId: String,
            databaseEngine: String,
            instanceType: String,
            purchaseOption: String,
            region: String,
            expirationDate: String? = nil,
            isMultiAz: Bool? = nil,
            numberOfNfus: Double? = nil,
            numberOfReservations: Double? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.commitmentId = commitmentId
            self.databaseEngine = databaseEngine
            self.instanceType = instanceType
            self.purchaseOption = purchaseOption
            self.region = region
            self.expirationDate = expirationDate
            self.isMultiAz = isMultiAz
            self.numberOfNfus = numberOfNfus
            self.numberOfReservations = numberOfReservations
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}
