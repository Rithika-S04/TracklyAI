namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:05
			public class ProjectModel
			{

			 public System.Guid ?Projectid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string projectno{ get; set; }

[xssFilter]
public string? projectname{ get; set; }

[xssFilter]
public string? projectdescription{ get; set; }

public Guid? projectowner	{ get; set; }

[xssFilter]
public string? teamname{ get; set; }

public Guid? teammembername	{ get; set; }

[xssFilter]
public string? teammemberstatus{ get; set; }

public Guid? projecttype	{ get; set; }

public Guid? projectcategory	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? startdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? estimatedenddate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? actualenddate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? deadline	{ get; set; }

[xssFilter]
public string? healthstatus{ get; set; }

[xssFilter]
public string? projectstatus{ get; set; }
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
			

			public class ProjectModelValidator: AbstractValidator<ProjectModel>
			{
					 
					public ProjectModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Project", () =>
                                    {
                                        {RuleFor(m => m.projectno)
.MaximumLength(256).WithMessage("The allowed length of Project No is 256 characters or fewer")
;





RuleFor(m => m.startdate)


;
RuleFor(m => m.estimatedenddate)


;
RuleFor(m => m.actualenddate)


;
RuleFor(m => m.deadline)


;


}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Project", () =>
                                    {
                                        {RuleFor(m => m.projectno)
.MaximumLength(256).WithMessage("The allowed length of Project No is 256 characters or fewer")
;





RuleFor(m => m.startdate)


;
RuleFor(m => m.estimatedenddate)


;
RuleFor(m => m.actualenddate)


;
RuleFor(m => m.deadline)


;


}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
