namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:57
			public class ClientInfoModel
			{

			 public System.Guid ?ClientInfoid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string clientid{ get; set; }

[xssFilter]
public string clientname{ get; set; }

[xssFilter]
public string? email{ get; set; }

[xssFilter]
public string industry{ get; set; }

[xssFilter]
public string companysize{ get; set; }

[xssFilter]
public string billingtier{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime contractstartdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? contractenddate	{ get; set; }

[xssFilter]
public string paymentterm{ get; set; }

[xssFilter]
public string status{ get; set; }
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
			

			public class ClientInfoModelValidator: AbstractValidator<ClientInfoModel>
			{
					 
					public ClientInfoModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Client_Info", () =>
                                    {
                                        {RuleFor(m => m.clientid)
.MaximumLength(256).WithMessage("The allowed length of Client ID is 256 characters or fewer")
;
RuleFor(m => m.clientname)
.NotEmpty().WithMessage("Client Name is required")
.MaximumLength(128).WithMessage("The allowed length of Client Name is 128 characters or fewer")
;
RuleFor(m => m.email)
.MaximumLength(128).WithMessage("The allowed length of Email is 128 characters or fewer")
.EmailAddress()

;
RuleFor(m => m.industry)
.NotEmpty().WithMessage("Industry is required")
;
RuleFor(m => m.companysize)
.NotEmpty().WithMessage("Company Size is required")
;
RuleFor(m => m.billingtier)
.NotEmpty().WithMessage("Billing Tier is required")
;
RuleFor(m => m.contractstartdate)
.NotEmpty().WithMessage("Contract Start Date is required")


;
RuleFor(m => m.contractenddate)


;
RuleFor(m => m.paymentterm)
.NotEmpty().WithMessage("Payment Terms is required")
.MaximumLength(256).WithMessage("The allowed length of Payment Terms is 256 characters or fewer")
;
RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Client_Info", () =>
                                    {
                                        {RuleFor(m => m.clientid)
.MaximumLength(256).WithMessage("The allowed length of Client ID is 256 characters or fewer")
;
RuleFor(m => m.clientname)
.NotEmpty().WithMessage("Client Name is required")
.MaximumLength(128).WithMessage("The allowed length of Client Name is 128 characters or fewer")
;
RuleFor(m => m.email)
.MaximumLength(128).WithMessage("The allowed length of Email is 128 characters or fewer")
.EmailAddress()

;
RuleFor(m => m.industry)
.NotEmpty().WithMessage("Industry is required")
;
RuleFor(m => m.companysize)
.NotEmpty().WithMessage("Company Size is required")
;
RuleFor(m => m.billingtier)
.NotEmpty().WithMessage("Billing Tier is required")
;
RuleFor(m => m.contractstartdate)
.NotEmpty().WithMessage("Contract Start Date is required")


;
RuleFor(m => m.contractenddate)


;
RuleFor(m => m.paymentterm)
.NotEmpty().WithMessage("Payment Terms is required")
.MaximumLength(256).WithMessage("The allowed length of Payment Terms is 256 characters or fewer")
;
RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
