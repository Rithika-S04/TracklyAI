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

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:58
			    public class PRDAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public PRDAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        
              public virtual string Add_PR(PRModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_PR\"(@pvar_prid,@pvar_tenantid,@pvar_sourcebranch,@pvar_targetbranch,@pvar_title,@pvar_description,@pvar_assignee,@pvar_reviewer,@pvar_label,@pvar_mergecanstart,@pvar_scheduleddate,@pvar_commits,@pvar_changes,@pvar_reviewcomment,@pvar_mergedby,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_prid",NpgsqlDbType.Uuid,(object)model.PRid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcebranch",NpgsqlDbType.Varchar,(object)model.sourcebranch??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_targetbranch",NpgsqlDbType.Varchar,(object)model.targetbranch??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_title",NpgsqlDbType.Varchar,(object)model.title??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_description",NpgsqlDbType.Varchar,(object)model.description??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_assignee",NpgsqlDbType.Varchar,(object)model.assignee??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewer",NpgsqlDbType.Varchar,(object)model.reviewer??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_label",NpgsqlDbType.Varchar,(object)model.label??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_mergecanstart",NpgsqlDbType.Varchar,(object)model.mergecanstart??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_scheduleddate",NpgsqlDbType.Timestamp,(object)model.scheduleddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_commits",NpgsqlDbType.Varchar,(object)model.commits??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_changes",NpgsqlDbType.Varchar,(object)model.changes??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewcomment",NpgsqlDbType.Varchar,(object)model.reviewcomment??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_mergedby",NpgsqlDbType.Varchar,(object)model.mergedby??DBNull.Value);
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
public virtual PRModel getById_PR(string PRid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_PR\"(@pvar_prid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_prid",(object)PRid??DBNull.Value);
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
											return ModelConverter.ConvertDataRowToModel<PRModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_PR(PRModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_PR\"(@pvar_prid,@pvar_tenantid,@pvar_sourcebranch,@pvar_targetbranch,@pvar_title,@pvar_description,@pvar_assignee,@pvar_reviewer,@pvar_label,@pvar_mergecanstart,@pvar_scheduleddate,@pvar_commits,@pvar_changes,@pvar_reviewcomment,@pvar_mergedby,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_prid",NpgsqlDbType.Uuid,(object)model.PRid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sourcebranch",NpgsqlDbType.Varchar,(object)model.sourcebranch??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_targetbranch",NpgsqlDbType.Varchar,(object)model.targetbranch??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_title",NpgsqlDbType.Varchar,(object)model.title??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_description",NpgsqlDbType.Varchar,(object)model.description??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_assignee",NpgsqlDbType.Varchar,(object)model.assignee??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewer",NpgsqlDbType.Varchar,(object)model.reviewer??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_label",NpgsqlDbType.Varchar,(object)model.label??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_mergecanstart",NpgsqlDbType.Varchar,(object)model.mergecanstart??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_scheduleddate",NpgsqlDbType.Timestamp,(object)model.scheduleddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_commits",NpgsqlDbType.Varchar,(object)model.commits??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_changes",NpgsqlDbType.Varchar,(object)model.changes??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reviewcomment",NpgsqlDbType.Varchar,(object)model.reviewcomment??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_mergedby",NpgsqlDbType.Varchar,(object)model.mergedby??DBNull.Value);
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
public virtual string  Remove_PR(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_PR\"(@pvar_prid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_prid",(object)id??DBNull.Value);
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
public virtual JObject PR_List(string tenantid
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"PR_List\"(@pvar_tenantid,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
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
			   
			 
public virtual System.Data.DataTable get_all_PR(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_PR\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable getById_allinfo_PR(string PRid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_PR\"(@pvar_prid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_prid",(object)PRid??DBNull.Value);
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
