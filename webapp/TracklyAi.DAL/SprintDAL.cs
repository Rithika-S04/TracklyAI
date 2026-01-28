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

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:12
			    public class SprintDAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public SprintDAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        
              public virtual string Add_Sprint(SprintModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_Sprint\"(@pvar_sprintid,@pvar_tenantid,@pvar_project,@pvar_sprintno,@pvar_sprintname,@pvar_sprintstartdate,@pvar_sprintenddate,@pvar_sprintgoal,@pvar_sprintvelocity,@pvar_sprintstatus,@pvar_teammember,@pvar_retrospectivenote,@pvar_sprintreviewdate,@pvar_epic,@pvar_story,@pvar_task,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_sprintid",NpgsqlDbType.Uuid,(object)model.Sprintid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintno",NpgsqlDbType.Varchar,(object)model.sprintno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintname",NpgsqlDbType.Varchar,(object)model.sprintname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintstartdate",NpgsqlDbType.Date,(object)model.sprintstartdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintenddate",NpgsqlDbType.Date,(object)model.sprintenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintgoal",NpgsqlDbType.Varchar,(object)model.sprintgoal??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintvelocity",NpgsqlDbType.Integer,(object)model.sprintvelocity??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintstatus",NpgsqlDbType.Varchar,(object)model.sprintstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_teammember",NpgsqlDbType.Varchar,(object)model.teammember??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_retrospectivenote",NpgsqlDbType.Varchar,(object)model.retrospectivenote??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintreviewdate",NpgsqlDbType.Date,(object)model.sprintreviewdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_epic",NpgsqlDbType.Varchar,(object)model.epic??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_story",NpgsqlDbType.Varchar,(object)model.story??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_task",NpgsqlDbType.Varchar,(object)model.task??DBNull.Value);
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
public virtual SprintModel getById_Sprint(string Sprintid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Sprint\"(@pvar_sprintid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_sprintid",(object)Sprintid??DBNull.Value);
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
											return ModelConverter.ConvertDataRowToModel<SprintModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_Sprint(SprintModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_Sprint\"(@pvar_sprintid,@pvar_tenantid,@pvar_project,@pvar_sprintno,@pvar_sprintname,@pvar_sprintstartdate,@pvar_sprintenddate,@pvar_sprintgoal,@pvar_sprintvelocity,@pvar_sprintstatus,@pvar_teammember,@pvar_retrospectivenote,@pvar_sprintreviewdate,@pvar_epic,@pvar_story,@pvar_task,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_sprintid",NpgsqlDbType.Uuid,(object)model.Sprintid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintno",NpgsqlDbType.Varchar,(object)model.sprintno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintname",NpgsqlDbType.Varchar,(object)model.sprintname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintstartdate",NpgsqlDbType.Date,(object)model.sprintstartdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintenddate",NpgsqlDbType.Date,(object)model.sprintenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintgoal",NpgsqlDbType.Varchar,(object)model.sprintgoal??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintvelocity",NpgsqlDbType.Integer,(object)model.sprintvelocity??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintstatus",NpgsqlDbType.Varchar,(object)model.sprintstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_teammember",NpgsqlDbType.Varchar,(object)model.teammember??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_retrospectivenote",NpgsqlDbType.Varchar,(object)model.retrospectivenote??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_sprintreviewdate",NpgsqlDbType.Date,(object)model.sprintreviewdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_epic",NpgsqlDbType.Varchar,(object)model.epic??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_story",NpgsqlDbType.Varchar,(object)model.story??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_task",NpgsqlDbType.Varchar,(object)model.task??DBNull.Value);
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
public virtual string  Remove_Sprint(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_Sprint\"(@pvar_sprintid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_sprintid",(object)id??DBNull.Value);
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
public virtual JObject Sprint_List(string tenantid
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"Sprint_List\"(@pvar_tenantid,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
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
			   
			 
public virtual System.Data.DataTable get_all_Sprint(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_Sprint\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable getById_allinfo_Sprint(string Sprintid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_Sprint\"(@pvar_sprintid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_sprintid",(object)Sprintid??DBNull.Value);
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
			  
public virtual System.Data.DataTable lookup_Sprint_project(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Sprint_project\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Sprint_teammember(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Sprint_teammember\"(@pvar_tenantid)", npsql))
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
