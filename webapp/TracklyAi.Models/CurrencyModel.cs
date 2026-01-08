namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:59
			public class CurrencyModel
			{

			 public System.Guid ?Currencyid	{ get; set; }

public Guid? country	{ get; set; }

[xssFilter]
public string? currencyname{ get; set; }

[xssFilter]
public string? currencycode{ get; set; }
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
			

			public class CurrencyModelValidator: AbstractValidator<CurrencyModel>
			{
					 
					public CurrencyModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Currency", () =>
                                    {
                                        {


}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Currency", () =>
                                    {
                                        {


}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
