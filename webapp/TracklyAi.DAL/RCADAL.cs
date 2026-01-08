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

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:33
			    public class RCADAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public RCADAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        
              public virtual string Add_RCA(RCAModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_RCA\"(@pvar_rcaid,@pvar_tenantid,@pvar_rcano,@pvar_task,@pvar_preparedby,@pvar_origintype,@pvar_phaseintroduced,@pvar_phasedetected,@pvar_defectdescription,@pvar_rootcausetype,@pvar_rootcausesummary,@pvar_whyanalysis,@pvar_contributingfactors,@pvar_correctiveaction,@pvar_preventiveaction,@pvar_reviewedby,@pvar_reviewercomments,@pvar_nextstep,@pvar_estimatedhrs,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_rcaid",NpgsqlDbType.Uuid,(object)model.RCAid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rcano",NpgsqlDbType.Varchar,(object)model.rcano??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_task",NpgsqlDbType.Uuid,(object)model.task??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_preparedby",NpgsqlDbType.Uuid,(object)model.preparedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_origintype",NpgsqlDbType.Varchar,(object)model.origintype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_phaseintroduced",NpgsqlDbType.Varchar,(object)model.phaseintroduced??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_phasedetected",NpgsqlDbType.Varchar,(object)model.phasedetected??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_defectdescription",NpgsqlDbType.Varchar,(object)model.defectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rootcausetype",NpgsqlDbType.Varchar,(object)model.rootcausetype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rootcausesummary",NpgsqlDbType.Varchar,(object)model.rootcausesummary??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_whyanalysis",NpgsqlDbType.Varchar,(object)model.whyanalysis??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_contributingfactors",NpgsqlDbType.Varchar,(object)model.contributingfactors??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_correctiveaction",NpgsqlDbType.Varchar,(object)model.correctiveaction??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_preventiveaction",NpgsqlDbType.Varchar,(object)model.preventiveaction??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewedby",NpgsqlDbType.Uuid,(object)model.reviewedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewercomments",NpgsqlDbType.Varchar,(object)model.reviewercomments??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_nextstep",NpgsqlDbType.Varchar,(object)model.nextstep??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedhrs",NpgsqlDbType.Integer,(object)model.estimatedhrs??DBNull.Value);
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
public virtual RCAModel getById_RCA(string RCAid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_RCA\"(@pvar_rcaid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_rcaid",(object)RCAid??DBNull.Value);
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
											return ModelConverter.ConvertDataRowToModel<RCAModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_RCA(RCAModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_RCA\"(@pvar_rcaid,@pvar_tenantid,@pvar_rcano,@pvar_task,@pvar_preparedby,@pvar_origintype,@pvar_phaseintroduced,@pvar_phasedetected,@pvar_defectdescription,@pvar_rootcausetype,@pvar_rootcausesummary,@pvar_whyanalysis,@pvar_contributingfactors,@pvar_correctiveaction,@pvar_preventiveaction,@pvar_reviewedby,@pvar_reviewercomments,@pvar_nextstep,@pvar_estimatedhrs,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_rcaid",NpgsqlDbType.Uuid,(object)model.RCAid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rcano",NpgsqlDbType.Varchar,(object)model.rcano??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_task",NpgsqlDbType.Uuid,(object)model.task??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_preparedby",NpgsqlDbType.Uuid,(object)model.preparedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_origintype",NpgsqlDbType.Varchar,(object)model.origintype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_phaseintroduced",NpgsqlDbType.Varchar,(object)model.phaseintroduced??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_phasedetected",NpgsqlDbType.Varchar,(object)model.phasedetected??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_defectdescription",NpgsqlDbType.Varchar,(object)model.defectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rootcausetype",NpgsqlDbType.Varchar,(object)model.rootcausetype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_rootcausesummary",NpgsqlDbType.Varchar,(object)model.rootcausesummary??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_whyanalysis",NpgsqlDbType.Varchar,(object)model.whyanalysis??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_contributingfactors",NpgsqlDbType.Varchar,(object)model.contributingfactors??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_correctiveaction",NpgsqlDbType.Varchar,(object)model.correctiveaction??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_preventiveaction",NpgsqlDbType.Varchar,(object)model.preventiveaction??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewedby",NpgsqlDbType.Uuid,(object)model.reviewedby??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewercomments",NpgsqlDbType.Varchar,(object)model.reviewercomments??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_nextstep",NpgsqlDbType.Varchar,(object)model.nextstep??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedhrs",NpgsqlDbType.Integer,(object)model.estimatedhrs??DBNull.Value);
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
public virtual string  Remove_RCA(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_RCA\"(@pvar_rcaid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_rcaid",(object)id??DBNull.Value);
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
public virtual JObject RCA_List(string tenantid
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"RCA_List\"(@pvar_tenantid,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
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
			   
			 
public virtual System.Data.DataTable get_all_RCA(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_RCA\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable getById_allinfo_RCA(string RCAid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_RCA\"(@pvar_rcaid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_rcaid",(object)RCAid??DBNull.Value);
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
			  
public virtual System.Data.DataTable lookup_RCA_task(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_RCA_task\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_RCA_preparedby(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_RCA_preparedby\"(@pvar_tenantid)", npsql))
						                                    {
                                            
                                                                dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);  
																
																 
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
public virtual System.Data.DataTable lookup_RCA_reviewedby(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_RCA_reviewedby\"(@pvar_tenantid)", npsql))
						                                    {
                                            
                                                                dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);  
																
																 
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
