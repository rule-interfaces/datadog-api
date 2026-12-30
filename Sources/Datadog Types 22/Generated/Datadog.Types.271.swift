import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Step: Hashable, Sendable, JSON.Coded {
        @Named("actionId")
        public var actionId: String
        public var name: String
        @Named("completionGate")
        public var completionGate: Datadog.CompletionGate?
        @Named("connectionLabel")
        public var connectionLabel: String?
        public var display: Datadog.StepDisplay?
        @Named("errorHandlers")
        public var errorHandlers: [Datadog.ErrorHandler]?
        @Named("outboundEdges")
        public var outboundEdges: [Datadog.OutboundEdge]?
        public var parameters: [Datadog.Parameter]?
        @Named("readinessGate")
        public var readinessGate: Datadog.ReadinessGate?

        public init(
            actionId: String,
            name: String,
            completionGate: Datadog.CompletionGate? = nil,
            connectionLabel: String? = nil,
            display: Datadog.StepDisplay? = nil,
            errorHandlers: [Datadog.ErrorHandler]? = nil,
            outboundEdges: [Datadog.OutboundEdge]? = nil,
            parameters: [Datadog.Parameter]? = nil,
            readinessGate: Datadog.ReadinessGate? = nil
        ) {
            self.actionId = actionId
            self.name = name
            self.completionGate = completionGate
            self.connectionLabel = connectionLabel
            self.display = display
            self.errorHandlers = errorHandlers
            self.outboundEdges = outboundEdges
            self.parameters = parameters
            self.readinessGate = readinessGate
        }
    }
}
