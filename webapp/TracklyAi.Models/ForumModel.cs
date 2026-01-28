namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:51
			public class ForumModel
			{

			 public System.Guid ?Forumid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string name{ get; set; }

[xssFilter]
public string? description{ get; set; }

public Guid? type	{ get; set; }

public int? orderindex{ get; set; }

public int? threadcount{ get; set; }

public int? messagecount{ get; set; }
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
			

			public class ForumModelValidator: AbstractValidator<ForumModel>
			{
					 
					public ForumModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Forum", () =>
                                    {
                                        {RuleFor(m => m.name)
.NotEmpty().WithMessage("Name is required")
.MaximumLength(128).WithMessage("The allowed length of Name is 128 characters or fewer")
;


RuleFor(m => m.orderindex)
.LessThanOrEqualTo(99999999).WithMessage("Order Index should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.threadcount)
.LessThanOrEqualTo(99999999).WithMessage("Thread Count should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.messagecount)
.LessThanOrEqualTo(99999999).WithMessage("Message Count should be LessThanOrEqualTo 99999999")

;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Forum", () =>
                                    {
                                        {RuleFor(m => m.name)
.NotEmpty().WithMessage("Name is required")
.MaximumLength(128).WithMessage("The allowed length of Name is 128 characters or fewer")
;


RuleFor(m => m.orderindex)
.LessThanOrEqualTo(99999999).WithMessage("Order Index should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.threadcount)
.LessThanOrEqualTo(99999999).WithMessage("Thread Count should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.messagecount)
.LessThanOrEqualTo(99999999).WithMessage("Message Count should be LessThanOrEqualTo 99999999")

;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
