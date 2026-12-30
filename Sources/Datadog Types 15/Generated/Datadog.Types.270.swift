public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultSubTest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var playingTab: Int64?
        public var rumContext: Datadog.SyntheticsTestResultRumContext?

        public init(id: String? = nil, playingTab: Int64? = nil, rumContext: Datadog.SyntheticsTestResultRumContext? = nil) {
            self.id = id
            self.playingTab = playingTab
            self.rumContext = rumContext
        }
    }
}
