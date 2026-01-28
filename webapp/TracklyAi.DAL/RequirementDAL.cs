namespace TracklyAi.DAL{
			    using System;
			    using System.Text;
			    using System.Data;
			    using System.Data.Common;
			    using TracklyAi.Models;
			    using EncrypDecrypt;
			    using Newtonsoft.Json;
				using Newtonsoft.Json.Linq;
                using Npgsql;
				using NpgsqlTypes;
				using System.Text.RegularExpressions;

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:19
			    public class RequirementDAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public RequirementDAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        public virtual System.Data.DataTable getById_referenceslink(string Requirementid)
			 {
					DataTable dataTable=new DataTable();
					DataSet dataSet=new DataSet();
					try
					{
						  
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Requirement_referenceslink\"(@pvar_requirementid)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_requirementid",(object)Requirementid??DBNull.Value);
								
									using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
									{
										dataSet.Reset();
										dataAdapter.Fill(dataSet);
										dataTable = dataSet.Tables[0];
										if (dbCommand.Connection.State != ConnectionState.Closed)
										{
											dbCommand.Connection.Dispose();
										}
									}
								}
								npsql.Close();
							}

						
					}catch{
						throw;
					}

					return dataTable;


			 }


              public virtual string Add_Requirement(RequirementModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_Requirement\"(@pvar_requirementid,@pvar_tenantid,@pvar_project,@pvar_requirementno,@pvar_requirementtitle,@pvar_requirementtype,@pvar_requirementdescription,@pvar_detailedspecification,@pvar_linkedrequirement,@pvar_sourcetype,@pvar_sourcedetail,@pvar_submittedby,@pvar_submitteddate,@pvar_prioritylevel,@pvar_businessvalue,@pvar_businessimpact,@pvar_status,@pvar_scopein,@pvar_complexity,@pvar_estimatedefforthour,@pvar_stakeholder,@pvar_primarystakeholder,@pvar_businessowner,@pvar_technicalowner,@pvar_rishlevel,@pvar_riskdescription,@pvar_constraintsin,@pvar_assumptions,@pvar_attachment,@pvar_referenceslink,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_requirementid",NpgsqlDbType.Uuid,(object)model.Requirementid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementno",NpgsqlDbType.Varchar,(object)model.requirementno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementtitle",NpgsqlDbType.Varchar,(object)model.requirementtitle??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementtype",NpgsqlDbType.Varchar,(object)model.requirementtype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementdescription",NpgsqlDbType.Varchar,(object)model.requirementdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_detailedspecification",NpgsqlDbType.Varchar,(object)model.detailedspecification??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_linkedrequirement",NpgsqlDbType.Varchar,(object)model.linkedrequirement??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcetype",NpgsqlDbType.Varchar,(object)model.sourcetype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcedetail",NpgsqlDbType.Varchar,(object)model.sourcedetail??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_submittedby",NpgsqlDbType.Uuid,(object)model.submittedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_submitteddate",NpgsqlDbType.Timestamp,(object)model.submitteddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_prioritylevel",NpgsqlDbType.Varchar,(object)model.prioritylevel??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessvalue",NpgsqlDbType.Integer,(object)model.businessvalue??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessimpact",NpgsqlDbType.Varchar,(object)model.businessimpact??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_status",NpgsqlDbType.Varchar,(object)model.status??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_scopein",NpgsqlDbType.Varchar,(object)model.scopein??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_complexity",NpgsqlDbType.Varchar,(object)model.complexity??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedefforthour",NpgsqlDbType.Integer,(object)model.estimatedefforthour??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_stakeholder",NpgsqlDbType.Varchar,(object)model.stakeholder??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_primarystakeholder",NpgsqlDbType.Uuid,(object)model.primarystakeholder??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessowner",NpgsqlDbType.Uuid,(object)model.businessowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_technicalowner",NpgsqlDbType.Uuid,(object)model.technicalowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rishlevel",NpgsqlDbType.Varchar,(object)model.rishlevel??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_riskdescription",NpgsqlDbType.Varchar,(object)model.riskdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_constraintsin",NpgsqlDbType.Varchar,(object)model.constraintsin??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_assumptions",NpgsqlDbType.Varchar,(object)model.assumptions??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_attachment",NpgsqlDbType.Varchar,(object)model.attachment??DBNull.Value);
if(model.referenceslink !=null  && model.referenceslink.Count >0)
dbCommand.Parameters.AddWithValue("pvar_referenceslink",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.referenceslink));
else
dbCommand.Parameters.AddWithValue("pvar_referenceslink",NpgsqlDbType.Json,DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_createduser",NpgsqlDbType.Uuid,(object)model.createduser??DBNull.Value);	
															
										
                                        NpgsqlParameter outParm = new NpgsqlParameter("pvar_returnMessage", NpgsqlDbType.Varchar)
                                        {
                                             Direction = ParameterDirection.Output
                                        };
                                        dbCommand.Parameters.Add(outParm);

                                        dbCommand.ExecuteNonQuery();
								        ResponseMessage = outParm.Value.ToString();
								        if (dbCommand.Connection.State != ConnectionState.Closed)
                    			        {
										         dbCommand.Connection.Dispose();
								        }

						        }
						        npsql.Close();
					        }
 

					}catch(Exception ex){
						ResponseMessage=ex.Message;
						Console.WriteLine(ex);
					} 
					
					return ResponseMessage;

			   }
public virtual RequirementModel getById_Requirement(string Requirementid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Requirement\"(@pvar_requirementid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_requirementid",(object)Requirementid??DBNull.Value);
														using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
														{
															dataSet.Reset();
															dataAdapter.Fill(dataSet);
															dataTable = dataSet.Tables[0];
															if (dbCommand.Connection.State != ConnectionState.Closed)
															{
																dbCommand.Connection.Dispose();
															}
														}
													}
													npsql.Close();
												}
					 
										}catch{
												throw;
										}
										if (dataTable.Rows.Count > 0)
										{
											DataRow row = dataTable.Rows[0];
											return ModelConverter.ConvertDataRowToModel<RequirementModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_Requirement(RequirementModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_Requirement\"(@pvar_requirementid,@pvar_tenantid,@pvar_project,@pvar_requirementno,@pvar_requirementtitle,@pvar_requirementtype,@pvar_requirementdescription,@pvar_detailedspecification,@pvar_linkedrequirement,@pvar_sourcetype,@pvar_sourcedetail,@pvar_submittedby,@pvar_submitteddate,@pvar_prioritylevel,@pvar_businessvalue,@pvar_businessimpact,@pvar_status,@pvar_scopein,@pvar_complexity,@pvar_estimatedefforthour,@pvar_stakeholder,@pvar_primarystakeholder,@pvar_businessowner,@pvar_technicalowner,@pvar_rishlevel,@pvar_riskdescription,@pvar_constraintsin,@pvar_assumptions,@pvar_attachment,@pvar_referenceslink,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_requirementid",NpgsqlDbType.Uuid,(object)model.Requirementid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementno",NpgsqlDbType.Varchar,(object)model.requirementno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementtitle",NpgsqlDbType.Varchar,(object)model.requirementtitle??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementtype",NpgsqlDbType.Varchar,(object)model.requirementtype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_requirementdescription",NpgsqlDbType.Varchar,(object)model.requirementdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_detailedspecification",NpgsqlDbType.Varchar,(object)model.detailedspecification??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_linkedrequirement",NpgsqlDbType.Varchar,(object)model.linkedrequirement??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcetype",NpgsqlDbType.Varchar,(object)model.sourcetype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcedetail",NpgsqlDbType.Varchar,(object)model.sourcedetail??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_submittedby",NpgsqlDbType.Uuid,(object)model.submittedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_submitteddate",NpgsqlDbType.Timestamp,(object)model.submitteddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_prioritylevel",NpgsqlDbType.Varchar,(object)model.prioritylevel??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessvalue",NpgsqlDbType.Integer,(object)model.businessvalue??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessimpact",NpgsqlDbType.Varchar,(object)model.businessimpact??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_status",NpgsqlDbType.Varchar,(object)model.status??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_scopein",NpgsqlDbType.Varchar,(object)model.scopein??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_complexity",NpgsqlDbType.Varchar,(object)model.complexity??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedefforthour",NpgsqlDbType.Integer,(object)model.estimatedefforthour??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_stakeholder",NpgsqlDbType.Varchar,(object)model.stakeholder??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_primarystakeholder",NpgsqlDbType.Uuid,(object)model.primarystakeholder??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_businessowner",NpgsqlDbType.Uuid,(object)model.businessowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_technicalowner",NpgsqlDbType.Uuid,(object)model.technicalowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rishlevel",NpgsqlDbType.Varchar,(object)model.rishlevel??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_riskdescription",NpgsqlDbType.Varchar,(object)model.riskdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_constraintsin",NpgsqlDbType.Varchar,(object)model.constraintsin??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_assumptions",NpgsqlDbType.Varchar,(object)model.assumptions??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_attachment",NpgsqlDbType.Varchar,(object)model.attachment??DBNull.Value);
if(model.referenceslink !=null  && model.referenceslink.Count >0)
dbCommand.Parameters.AddWithValue("pvar_referenceslink",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.referenceslink));
else
dbCommand.Parameters.AddWithValue("pvar_referenceslink",NpgsqlDbType.Json,DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_modifieduser",NpgsqlDbType.Uuid,model.modifieduser);	
															
										NpgsqlParameter outParm = new NpgsqlParameter("@returnMessage", NpgsqlDbType.Varchar)
										{
											 Direction = ParameterDirection.Output
										};
										dbCommand.Parameters.Add(outParm);

										dbCommand.ExecuteNonQuery();
										ResponseMessage = outParm.Value.ToString();
										if (dbCommand.Connection.State != ConnectionState.Closed)
										{
												 dbCommand.Connection.Dispose();
										}

								}
								npsql.Close();
							}		 

					}catch(Exception ex){
						ResponseMessage=ex.Message;
					}
					
					return ResponseMessage;

			   }
public virtual string  Remove_Requirement(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_Requirement\"(@pvar_requirementid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_requirementid",(object)id??DBNull.Value);
										dbCommand.Parameters.AddWithValue("pvar_modifieduser",(object)loginUserID??DBNull.Value);
										NpgsqlParameter outParm = new NpgsqlParameter("@returnMessage", NpgsqlDbType.Varchar)
										{
											 Direction = ParameterDirection.Output
										};
										dbCommand.Parameters.Add(outParm);

										dbCommand.ExecuteNonQuery();
										ResponseMessage = outParm.Value.ToString();
										if (dbCommand.Connection.State != ConnectionState.Closed)
										{
												 dbCommand.Connection.Dispose();
										}

								}
								npsql.Close();
							}	 

					}catch(Exception ex){
						ResponseMessage=ex.Message;
					}
					
					return ResponseMessage;

			   }
public virtual JObject Requirement_List(string tenantid
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"Requirement_List\"(@pvar_tenantid,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);

									dbCommand.Parameters.AddWithValue("pvar_pagesize",(object)pagesize??DBNull.Value);
									dbCommand.Parameters.AddWithValue("pvar_pagenumber",(object)pagenumber??DBNull.Value);

									dbCommand.Parameters.AddWithValue("pvar_searchterm",(object)searchterm??DBNull.Value);
									if (sort_fields != null && sort_fields.Length > 2)
									dbCommand.Parameters.AddWithValue("pvar_sort_fields", NpgsqlDbType.Json, sort_fields);
									else
									dbCommand.Parameters.AddWithValue("pvar_sort_fields", NpgsqlDbType.Json, DBNull.Value);


									npsql.Open();
									dalResponse = dbCommand.ExecuteScalar();
									npsql.Close();
									
								}
								
							}

						 

					}catch{
						throw;
					}


					return JObject.Parse(dalResponse.ToString());	


					 

			   }
			   
			 
public virtual System.Data.DataTable get_all_Requirement(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_Requirement\"(@pvar_tenantid)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
									dbCommand.Parameters.AddWithValue("pvar_searchterm", (object)searchterm?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagesize", (object)pagesize ?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagenumber", (object)pagenumber ?? DBNull.Value);
									using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
									{
										dataSet.Reset();
										dataAdapter.Fill(dataSet);
										dataTable = dataSet.Tables[0];
										if (dbCommand.Connection.State != ConnectionState.Closed)
										{
											dbCommand.Connection.Dispose();
										}
									}
								}
								npsql.Close();
							}
						

					}catch{
						throw;
					}
					return dataTable;	


					 

			   }
public virtual System.Data.DataTable getById_allinfo_Requirement(string Requirementid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_Requirement\"(@pvar_requirementid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_requirementid",(object)Requirementid??DBNull.Value);
								using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
								{
									dataSet.Reset();
									dataAdapter.Fill(dataSet);
									dataTable = dataSet.Tables[0];
									if (dbCommand.Connection.State != ConnectionState.Closed)
									{
										dbCommand.Connection.Dispose();
									}
								}
							}
							npsql.Close();
						}
					 
				}catch{
						throw;
				}
				return dataTable;
			 }
			  
public virtual System.Data.DataTable lookup_Requirement_project(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Requirement_project\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
						                                    {
                                            
                                                                dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);  
																dbCommand.Parameters.AddWithValue("pvar_searchterm", (object)searchterm?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagesize", (object)pagesize ?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagenumber", (object)pagenumber ?? DBNull.Value);
																 
                                                                dbCommand.CommandType = CommandType.Text;
							                                    using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
                                                                {
                                                                    dataSet.Reset();
                                                                    dataAdapter.Fill(dataSet);
                                                                    dataTable = dataSet.Tables[0];
                                                                    if (dbCommand.Connection.State != ConnectionState.Closed)
												                    {
													                    dbCommand.Connection.Dispose();
												                    }
                                                                }
						                                    }
						                                    npsql.Close();
					                                    }
			 

										 
									        }catch{
										        throw;
									        }
									        return dataTable;
							        }
public virtual System.Data.DataTable lookup_Requirement_linkedrequirement(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Requirement_linkedrequirement\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
						                                    {
                                            
                                                                dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);  
																dbCommand.Parameters.AddWithValue("pvar_searchterm", (object)searchterm?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagesize", (object)pagesize ?? DBNull.Value);
                dbCommand.Parameters.AddWithValue("pvar_pagenumber", (object)pagenumber ?? DBNull.Value);
																 
                                                                dbCommand.CommandType = CommandType.Text;
							                                    using (NpgsqlDataAdapter dataAdapter = new NpgsqlDataAdapter(dbCommand))
                                                                {
                                                                    dataSet.Reset();
                                                                    dataAdapter.Fill(dataSet);
                                                                    dataTable = dataSet.Tables[0];
                                                                    if (dbCommand.Connection.State != ConnectionState.Closed)
												                    {
													                    dbCommand.Connection.Dispose();
												                    }
                                                                }
						                                    }
						                                    npsql.Close();
					                                    }
			 

										 
									        }catch{
										        throw;
									        }
									        return dataTable;
							        }







			    }


			    }
