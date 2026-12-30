public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestResultFull: Hashable, Sendable, JSON.Coded {
        public var check: Datadog.SyntheticsBrowserTestResultFullCheck?
        public var checkTime: Double?
        public var checkVersion: Int64?
        public var probeDc: String?
        public var result: Datadog.SyntheticsBrowserTestResultData?
        public var resultId: String?
        public var status: Int64?

        @inline(never)
        public init(
            check: Datadog.SyntheticsBrowserTestResultFullCheck? = nil,
            checkTime: Double? = nil,
            checkVersion: Int64? = nil,
            probeDc: String? = nil,
            result: Datadog.SyntheticsBrowserTestResultData? = nil,
            resultId: String? = nil,
            status: Int64? = nil
        ) {
            self.check = check
            self.checkTime = checkTime
            self.checkVersion = checkVersion
            self.probeDc = probeDc
            self.result = result
            self.resultId = resultId
            self.status = status
        }
    }
}
