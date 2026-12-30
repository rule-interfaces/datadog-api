public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPITestResultShort: Hashable, Sendable, JSON.Coded {
        public var checkTime: Double?
        public var probeDc: String?
        public var result: Datadog.SyntheticsAPITestResultShortResult?
        public var resultId: String?
        public var status: Int64?

        public init(checkTime: Double? = nil, probeDc: String? = nil, result: Datadog.SyntheticsAPITestResultShortResult? = nil, resultId: String? = nil, status: Int64? = nil) {
            self.checkTime = checkTime
            self.probeDc = probeDc
            self.result = result
            self.resultId = resultId
            self.status = status
        }
    }
}
