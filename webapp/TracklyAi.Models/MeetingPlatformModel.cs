namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:39
			public class MeetingPlatformModel
			{

			 public System.Guid ?MeetingPlatformid	{ get; set; }

[xssFilter]
public string? platformname{ get; set; }

[xssFilter]
public string? platformcode{ get; set; }

[xssFilter]
public string? platformdescription{ get; set; }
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
			

			public class MeetingPlatformModelValidator: AbstractValidator<MeetingPlatformModel>
			{
					 
					public MeetingPlatformModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Meeting_Platform", () =>
                                    {
                                        {


}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Meeting_Platform", () =>
                                    {
                                        {


}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
