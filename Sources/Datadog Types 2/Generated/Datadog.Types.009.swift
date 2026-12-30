public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardTab: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var widgetIds: [Int64]

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, widgetIds: [Int64]) {
            self.id = id
            self.name = name
            self.widgetIds = widgetIds
        }
    }
}
