namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09
			public class BugModel
			{

			 public System.Guid ?Bugid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string issueno{ get; set; }

public Guid? project	{ get; set; }

public Guid? modules	{ get; set; }

[xssFilter]
public string? modulename{ get; set; }

[xssFilter]
public string? issuetitle{ get; set; }

[xssFilter]
public string? issuedescription{ get; set; }

[xssFilter]
public string? issuescreenshort{ get; set; }

[xssFilter]
public string? issuetype{ get; set; }

public Guid? reportedby	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? reporteddate	{ get; set; }

public bool istriagged	{ get; set; }

[xssFilter]
public string? reviewstatus{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? revieweddate	{ get; set; }

[xssFilter]
public string? testerstatus{ get; set; }

[xssFilter]
public string? testercomment{ get; set; }

[xssFilter]
public string? results{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? testingcloseddate	{ get; set; }
public ICollection <Bug_applicationdetailsModel> applicationdetails { get; set; }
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
			

			public class BugModelValidator: AbstractValidator<BugModel>
			{
					 
					public BugModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Issues", () =>
                                    {
                                        {RuleFor(m => m.issueno)
.MaximumLength(256).WithMessage("The allowed length of Issue No is 256 characters or fewer")
;








RuleFor(m => m.reporteddate)


;


RuleFor(m => m.revieweddate)


;



RuleFor(m => m.testingcloseddate)


;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Issues", () =>
                                    {
                                        {RuleFor(m => m.issueno)
.MaximumLength(256).WithMessage("The allowed length of Issue No is 256 characters or fewer")
;








RuleFor(m => m.reporteddate)


;


RuleFor(m => m.revieweddate)


;



RuleFor(m => m.testingcloseddate)


;
}

                                    });

						 RuleForEach(x => x.applicationdetails).SetValidator(new Bug_applicationdetailsModelValidator());

						
					}

			}

                
			 public class Bug_applicationdetailsModel
			{

			 

public string? url{ get; set; }


public string? applicationusername{ get; set; }


public string? password{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?Bug_applicationdetailsid { get; set; }
public System.Guid ?Bugid { get; set; }



			}
			

			public class Bug_applicationdetailsModelValidator: AbstractValidator<Bug_applicationdetailsModel>
			{
				   
					public Bug_applicationdetailsModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Issues", () =>
                                                {
                                                    {}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Issues", () =>
                                                {
                                                    {}

                                                });

						
					}

			}




                

                
 

                

                

        

			}
