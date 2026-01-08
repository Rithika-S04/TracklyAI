namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39
			public class TaskModel
			{

			 public System.Guid ?Taskid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string tasknumber{ get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string? projectdescription{ get; set; }

public Guid? projectmodule	{ get; set; }

[xssFilter]
public string? moduledescription{ get; set; }

public Guid? tasktype	{ get; set; }

[xssFilter]
public string? taskname{ get; set; }

[xssFilter]
public string? taskdescription{ get; set; }

[xssFilter]
public string? attachment{ get; set; }

public Guid? owner	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? startdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? duedate	{ get; set; }

[xssFilter]
public string? priority{ get; set; }

[xssFilter]
public string? remindertype{ get; set; }

[xssFilter]
public string? reminderwhen{ get; set; }

[xssFilter]
public string? choosetime{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? reminderdate	{ get; set; }

[xssFilter]
public string? notifyuser{ get; set; }

public int? checklistcount{ get; set; }

[xssFilter]
public string? taskstatus{ get; set; }

[xssFilter]
public string? linkedtask{ get; set; }

[xssFilter]
public string? dependenttask{ get; set; }

[xssFilter]
public string? dependencytype{ get; set; }
public ICollection <Task_bugdetailsModel> bugdetails { get; set; }
public ICollection <Task_supportdetailsModel> supportdetails { get; set; }
public ICollection <Task_checklistModel> checklist { get; set; }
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
			

			public class TaskModelValidator: AbstractValidator<TaskModel>
			{
					 
					public TaskModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task", () =>
                                    {
                                        {RuleFor(m => m.tasknumber)
.MaximumLength(256).WithMessage("The allowed length of Task Number is 256 characters or fewer")
;









RuleFor(m => m.startdate)


;
RuleFor(m => m.duedate)


;






RuleFor(m => m.checklistcount)
.LessThanOrEqualTo(99999999).WithMessage("Check List Count should be LessThanOrEqualTo 99999999")

;




}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Task", () =>
                                    {
                                        {RuleFor(m => m.tasknumber)
.MaximumLength(256).WithMessage("The allowed length of Task Number is 256 characters or fewer")
;









RuleFor(m => m.startdate)


;
RuleFor(m => m.duedate)


;






RuleFor(m => m.checklistcount)
.LessThanOrEqualTo(99999999).WithMessage("Check List Count should be LessThanOrEqualTo 99999999")

;




}

                                    });

						 RuleForEach(x => x.bugdetails).SetValidator(new Task_bugdetailsModelValidator());
RuleForEach(x => x.supportdetails).SetValidator(new Task_supportdetailsModelValidator());
RuleForEach(x => x.checklist).SetValidator(new Task_checklistModelValidator());

						
					}

			}

                
			 public class Task_bugdetailsModel
			{

			 
public Guid? bug	{ get; set; }


public string? issuetitle{ get; set; }

public Guid? modules	{ get; set; }


public string? issuedescription{ get; set; }


public string? issuescreenshort{ get; set; }


public string? issuetype{ get; set; }

public Guid? reportedby	{ get; set; }

public bool istriagged	{ get; set; }


public string? reviewstatus{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?Task_bugdetailsid { get; set; }
public System.Guid ?Taskid { get; set; }



			}
			

			public class Task_bugdetailsModelValidator: AbstractValidator<Task_bugdetailsModel>
			{
				   
					public Task_bugdetailsModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task", () =>
                                                {
                                                    {}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Task", () =>
                                                {
                                                    {}

                                                });

						
					}

			}



			 public class Task_supportdetailsModel
			{

			 
public Guid? support	{ get; set; }


public string? supporttitle{ get; set; }

public Guid? project	{ get; set; }


public string? supportdescription{ get; set; }


public string? attachement{ get; set; }


public string? severity{ get; set; }

public DateTime? raiseddate	{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?Task_supportdetailsid { get; set; }
public System.Guid ?Taskid { get; set; }



			}
			

			public class Task_supportdetailsModelValidator: AbstractValidator<Task_supportdetailsModel>
			{
				   
					public Task_supportdetailsModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task", () =>
                                                {
                                                    {
}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Task", () =>
                                                {
                                                    {
}

                                                });

						
					}

			}



			 public class Task_checklistModel
			{

			 
public bool checkliststatus	{ get; set; }


public string? checklistitem{ get; set; }

public Guid? assignedto	{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?Task_checklistid { get; set; }
public System.Guid ?Taskid { get; set; }



			}
			

			public class Task_checklistModelValidator: AbstractValidator<Task_checklistModel>
			{
				   
					public Task_checklistModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Task", () =>
                                                {
                                                    {}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Task", () =>
                                                {
                                                    {}

                                                });

						
					}

			}




                

                
 

                

                

        

			}
