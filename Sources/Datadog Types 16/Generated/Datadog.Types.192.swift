public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyScope: Hashable, Sendable, JSON.Coded {
        public var aws: Datadog.ExecutionPolicyAWSScope?
        public var azure: Datadog.ExecutionPolicyAzureScope?
        public var kubernetes: Datadog.ExecutionPolicyKubernetesScope?
        public var remoteActionRshell: Datadog.ExecutionPolicyRemoteActionRshellScope?
        public var scripts: Datadog.ExecutionPolicyScriptScope?
        public var slack: Datadog.ExecutionPolicySlackScope?

        public init(
            aws: Datadog.ExecutionPolicyAWSScope? = nil,
            azure: Datadog.ExecutionPolicyAzureScope? = nil,
            kubernetes: Datadog.ExecutionPolicyKubernetesScope? = nil,
            remoteActionRshell: Datadog.ExecutionPolicyRemoteActionRshellScope? = nil,
            scripts: Datadog.ExecutionPolicyScriptScope? = nil,
            slack: Datadog.ExecutionPolicySlackScope? = nil
        ) {
            self.aws = aws
            self.azure = azure
            self.kubernetes = kubernetes
            self.remoteActionRshell = remoteActionRshell
            self.scripts = scripts
            self.slack = slack
        }
    }
}
