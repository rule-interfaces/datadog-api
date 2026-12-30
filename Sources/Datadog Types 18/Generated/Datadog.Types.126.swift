public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintReportResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PrintReportResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.PrintReportResponseData.TypeValue

        public init(attributes: Datadog.PrintReportResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .report
        }

        private init(attributes: Datadog.PrintReportResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.PrintReportResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PrintReportResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PrintReportResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case report
    }
}
