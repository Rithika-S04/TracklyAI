namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:32
			public class MeetingModel
			{

			 public System.Guid ?Meetingid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string meetingno{ get; set; }

[xssFilter]
public string? meetingtitle{ get; set; }

[xssFilter]
public string? meetingdescription{ get; set; }

public Guid? meetingtype	{ get; set; }

public Guid? project	{ get; set; }

public Guid? client	{ get; set; }

public Guid? milestone	{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? scheduledstart	{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? scheduledend	{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? actualstart	{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? actualend	{ get; set; }

[xssFilter]
public string? durationminutes{ get; set; }

[xssFilter]
public string? locationtype{ get; set; }

[xssFilter]
public string? physicallocation{ get; set; }

public Guid? virtualplatform	{ get; set; }

[xssFilter]
public string? meetingurl{ get; set; }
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
			

			public class MeetingModelValidator: AbstractValidator<MeetingModel>
			{
					 
					public MeetingModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Meeting", () =>
                                    {
                                        {RuleFor(m => m.meetingno)
.MaximumLength(256).WithMessage("The allowed length of Meeting No is 256 characters or fewer")
;















}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Meeting", () =>
                                    {
                                        {RuleFor(m => m.meetingno)
.MaximumLength(256).WithMessage("The allowed length of Meeting No is 256 characters or fewer")
;















}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
