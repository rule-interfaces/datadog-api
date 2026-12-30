#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Create.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Create.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Delete.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Items.List.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Items.List.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Items.Update.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Items.Update.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Items.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Items.Delete.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.List.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Create.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Get.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Update.route) }
            Self.record("DatadogContracts3.V2.ActionsDatastores.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.ActionsDatastores.Delete.route) }
            Self.record("DatadogContracts3.V2.Actions.AppKeyRegistrations.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.AppKeyRegistrations.List.route) }
            Self.record("DatadogContracts3.V2.Actions.AppKeyRegistrations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.AppKeyRegistrations.Get.route) }
            Self.record("DatadogContracts3.V2.Actions.AppKeyRegistrations.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.AppKeyRegistrations.Replace.route) }
            Self.record("DatadogContracts3.V2.Actions.AppKeyRegistrations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.AppKeyRegistrations.Delete.route) }
            Self.record("DatadogContracts3.V2.Actions.Connections.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Actions.Connections.Create.route) }
            Self.record("DatadogContracts3.V2.Actions.Connections.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Actions.Connections.Get.route) }
            Self.record("DatadogContracts3.V2.Actions.Connections.Update.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Actions.Connections.Update.route) }
            Self.record("DatadogContracts3.V2.Actions.Connections.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Actions.Connections.Delete.route) }
            Self.record("DatadogContracts3.V2.Actions.ExecutionPolicies.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.ExecutionPolicies.List.route) }
            Self.record("DatadogContracts3.V2.Actions.ExecutionPolicies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.ExecutionPolicies.Create.route) }
            Self.record("DatadogContracts3.V2.Actions.ExecutionPolicies.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.ExecutionPolicies.Get.route) }
            Self.record("DatadogContracts3.V2.Actions.ExecutionPolicies.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.ExecutionPolicies.Replace.route) }
            Self.record("DatadogContracts3.V2.Actions.ExecutionPolicies.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Actions.ExecutionPolicies.Delete.route) }
            Self.record("DatadogContracts3.V2.Agenthealth.Hosts.Issues.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.Agenthealth.Hosts.Issues.List.route) }
            Self.record("DatadogContracts3.V2.Agenthealth.Issues.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Agenthealth.Issues.List.route) }
            Self.record("DatadogContracts3.V2.Agenthealth.Issues.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Agenthealth.Issues.Get.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.List.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Create.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Get.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Update.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Delete.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.List.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Create.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Get.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Update.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Delete.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.List.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Create.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Get.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Update.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Update.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Delete.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.List.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.Create.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.Create.route) }
            Self.record("DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.AgentlessScanning.Ondemand.Aws.Get.route) }
            Self.record("DatadogContracts3.V2.AiGuard.Evaluate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.AiGuard.Evaluate.Run.route) }
            Self.record("DatadogContracts3.V2.AiImpact.UserActivity.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.AiImpact.UserActivity.Create.route) }
            Self.record("DatadogContracts3.V2.Annotation.Page.Get.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Annotation.Page.Get.route) }
            Self.record("DatadogContracts3.V2.Annotation.List.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Annotation.List.route) }
            Self.record("DatadogContracts3.V2.Annotation.Create.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Annotation.Create.route) }
            Self.record("DatadogContracts3.V2.Annotation.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Annotation.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts3.V2.Annotation.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.Annotation.Delete.route) }
            Self.record("DatadogContracts3.V2.AnonymizeUsers.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts3.V2.AnonymizeUsers.Replace.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Replace.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Delete.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Replace.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Replace.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Delete.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Replace.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Delete.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Replace.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Delete.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Create.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Get.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Delete.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Assignee.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Assignee.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.State.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.State.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Update.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Update.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Search.Run.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Search.Run.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Assignee.Update.route", expected: 5) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Assignee.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Entities.Get.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Entities.Get.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Incidents.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Incidents.Update.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.InvestigationQueries.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.InvestigationQueries.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.State.Update.route", expected: 5) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.State.Update.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.SuggestedActions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.SuggestedActions.List.route)
            }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Update.Update.route", expected: 5) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Update.Update.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.List.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.List.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Signals.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Signals.Get.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Terraform.Bulk.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Terraform.Bulk.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Terraform.Convert.route", expected: 4) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Terraform.Convert.route) }
            Self.record("DatadogContracts3.V2.SecurityMonitoring.Terraform.Get.route", expected: 3) { Benchmark.consume(DatadogContracts3.V2.SecurityMonitoring.Terraform.Get.route) }
        }
    }
#endif
