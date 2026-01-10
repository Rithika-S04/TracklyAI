namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53
			public class testimageModel
			{

			 public System.Guid ?testimageid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string testany{ get; set; }

[xssFilter]
public string testimage{ get; set; }

[xssFilter]
public string testdocumet{ get; set; }

[xssFilter]
public string testaudio{ get; set; }

[xssFilter]
public string testvideo{ get; set; }

[xssFilter]
public string testcamere{ get; set; }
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
			

			public class testimageModelValidator: AbstractValidator<testimageModel>
			{
					 
					public testimageModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_testimage", () =>
                                    {
                                        {RuleFor(m => m.testany)
.NotEmpty().WithMessage("testany is required")
;
RuleFor(m => m.testimage)
.NotEmpty().WithMessage("testimage is required")
;
RuleFor(m => m.testdocumet)
.NotEmpty().WithMessage("testdocumet is required")
;
RuleFor(m => m.testaudio)
.NotEmpty().WithMessage("testaudio is required")
;
RuleFor(m => m.testvideo)
.NotEmpty().WithMessage("testvideo is required")
;
RuleFor(m => m.testcamere)
.NotEmpty().WithMessage("test camere is required")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_testimage", () =>
                                    {
                                        {RuleFor(m => m.testany)
.NotEmpty().WithMessage("testany is required")
;
RuleFor(m => m.testimage)
.NotEmpty().WithMessage("testimage is required")
;
RuleFor(m => m.testdocumet)
.NotEmpty().WithMessage("testdocumet is required")
;
RuleFor(m => m.testaudio)
.NotEmpty().WithMessage("testaudio is required")
;
RuleFor(m => m.testvideo)
.NotEmpty().WithMessage("testvideo is required")
;
RuleFor(m => m.testcamere)
.NotEmpty().WithMessage("test camere is required")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
