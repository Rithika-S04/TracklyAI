namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:20
			public class TaskBreakdownModel
			{

			 public System.Guid ?TaskBreakdownid	{ get; set; }
public System.Guid ?verifiedby	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?verifieddate	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string breakdownno{ get; set; }

public Guid? taskdetails	{ get; set; }

[xssFilter]
public string? description{ get; set; }

[xssFilter]
										
               public string? attachment{ get; set; }

public Guid? owner	{ get; set; }

[xssFilter]
public string status{ get; set; }

[xssFilter]
public string? totalestimatedhour{ get; set; }

[xssFilter]
public string? verifiedstatus{ get; set; }
public ICollection <TaskBreakdown_taskModel> task { get; set; }
public ICollection <TaskBreakdown_breakdownandestimationModel> breakdownandestimation { get; set; }
public System.Guid ?createduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?createddate	{ get; set; }
public System.Guid ?modifieduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?modifieddate	{ get; set; }
public bool isdeleted	{ get; set; }
[xssFilter]
                        [Required(ErrorMessage = "craftmyapp_actionmethodname is required,please pass current action name")]
                        public String craftmyapp_actionmethodname{ get; set; }



			}
			

			public class TaskBreakdownModelValidator: AbstractValidator<TaskBreakdownModel>
			{
					 
					public TaskBreakdownModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task_Breakdown", () =>
                                    {
                                        {RuleFor(m => m.breakdownno)
.MaximumLength(256).WithMessage("The allowed length of Breakdown No is 256 characters or fewer")
;




RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;


}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Task_Breakdown", () =>
                                    {
                                        {RuleFor(m => m.breakdownno)
.MaximumLength(256).WithMessage("The allowed length of Breakdown No is 256 characters or fewer")
;




RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;


}

                                    });

						 RuleForEach(x => x.task).SetValidator(new TaskBreakdown_taskModelValidator());
RuleForEach(x => x.breakdownandestimation).SetValidator(new TaskBreakdown_breakdownandestimationModelValidator());

						
					}

			}

                
			 public class TaskBreakdown_taskModel
			{

			 

public string? estimatedhoursforthetask{ get; set; }

public List<TaskBreakdown_breakdownandestimationModel> breakdownandestimation { get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?TaskBreakdown_taskid { get; set; }
public System.Guid ?TaskBreakdownid { get; set; }



			}
			

			public class TaskBreakdown_taskModelValidator: AbstractValidator<TaskBreakdown_taskModel>
			{
				   
					public TaskBreakdown_taskModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task_Breakdown", () =>
                                                {
                                                    { RuleFor(model => model)
																							.Must(model =>
																							{
																									if (string.IsNullOrWhiteSpace(model.estimatedhoursforthetask.ToString()))
																										return true;

																									if (!decimal.TryParse(model.estimatedhoursforthetask.ToString(), out var totalMeterage))
																										return true;

																									if (model.breakdownandestimation == null || model.breakdownandestimation.Count == 0)
																										return true;

																									var sum = model.breakdownandestimation
																										.Select(x => decimal.TryParse(x.estimatedhour.ToString(), out var val) ? val : 0)
																										.Sum();

																									return sum <= totalMeterage;
																							})
																							.WithMessage("The sum of Estimated Hours must be less than or equal to Estimated hours for the task.");
}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Task_Breakdown", () =>
                                                {
                                                    { RuleFor(model => model)
																							.Must(model =>
																							{
																									if (string.IsNullOrWhiteSpace(model.estimatedhoursforthetask.ToString()))
																										return true;

																									if (!decimal.TryParse(model.estimatedhoursforthetask.ToString(), out var totalMeterage))
																										return true;

																									if (model.breakdownandestimation == null || model.breakdownandestimation.Count == 0)
																										return true;

																									var sum = model.breakdownandestimation
																										.Select(x => decimal.TryParse(x.estimatedhour.ToString(), out var val) ? val : 0)
																										.Sum();

																									return sum <= totalMeterage;
																							})
																							.WithMessage("The sum of Estimated Hours must be less than or equal to Estimated hours for the task.");
}

                                                });

						
					}

			}



			 public class TaskBreakdown_breakdownandestimationModel
			{

			 

public string? breakdown{ get; set; }

public int? estimatedhour{ get; set; }


public string? status{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }



			}
			

			public class TaskBreakdown_breakdownandestimationModelValidator: AbstractValidator<TaskBreakdown_breakdownandestimationModel>
			{
				   
					public TaskBreakdown_breakdownandestimationModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task_Breakdown", () =>
                                                {
                                                    {
}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Task_Breakdown", () =>
                                                {
                                                    {
}

                                                });

						
					}

			}




                

                
 

                

                 
                                                    public class TaskBreakdownReviewModel
                                                    {
                                                        public string TaskBreakdownid { get; set; }
                                                        public string reviewcomments { get; set; }
                                                        public string verifiedstatus { get; set; }
                                                        public string verifiedby { get; set; }

														

                                                    }

        

			}
