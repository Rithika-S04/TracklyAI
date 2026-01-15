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

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:12
			    public class ProjectDAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public ProjectDAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        
              public virtual string Add_Project(ProjectModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_Project\"(@pvar_projectid,@pvar_tenantid,@pvar_projectno,@pvar_projectname,@pvar_projectdescription,@pvar_projectowner,@pvar_projecttype,@pvar_projectcategory,@pvar_startdate,@pvar_estimatedenddate,@pvar_actualenddate,@pvar_deadline,@pvar_healthstatus,@pvar_projectstatus,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_projectid",NpgsqlDbType.Uuid,(object)model.Projectid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectno",NpgsqlDbType.Varchar,(object)model.projectno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectname",NpgsqlDbType.Varchar,(object)model.projectname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectdescription",NpgsqlDbType.Varchar,(object)model.projectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectowner",NpgsqlDbType.Uuid,(object)model.projectowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projecttype",NpgsqlDbType.Uuid,(object)model.projecttype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectcategory",NpgsqlDbType.Uuid,(object)model.projectcategory??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_startdate",NpgsqlDbType.Date,(object)model.startdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedenddate",NpgsqlDbType.Date,(object)model.estimatedenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_actualenddate",NpgsqlDbType.Date,(object)model.actualenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_deadline",NpgsqlDbType.Date,(object)model.deadline??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_healthstatus",NpgsqlDbType.Varchar,(object)model.healthstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectstatus",NpgsqlDbType.Varchar,(object)model.projectstatus??DBNull.Value);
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
public virtual ProjectModel getById_Project(string Projectid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Project\"(@pvar_projectid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_projectid",(object)Projectid??DBNull.Value);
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
											return ModelConverter.ConvertDataRowToModel<ProjectModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_Project(ProjectModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_Project\"(@pvar_projectid,@pvar_tenantid,@pvar_projectno,@pvar_projectname,@pvar_projectdescription,@pvar_projectowner,@pvar_projecttype,@pvar_projectcategory,@pvar_startdate,@pvar_estimatedenddate,@pvar_actualenddate,@pvar_deadline,@pvar_healthstatus,@pvar_projectstatus,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_projectid",NpgsqlDbType.Uuid,(object)model.Projectid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectno",NpgsqlDbType.Varchar,(object)model.projectno??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectname",NpgsqlDbType.Varchar,(object)model.projectname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectdescription",NpgsqlDbType.Varchar,(object)model.projectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectowner",NpgsqlDbType.Uuid,(object)model.projectowner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projecttype",NpgsqlDbType.Uuid,(object)model.projecttype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectcategory",NpgsqlDbType.Uuid,(object)model.projectcategory??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_startdate",NpgsqlDbType.Date,(object)model.startdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_estimatedenddate",NpgsqlDbType.Date,(object)model.estimatedenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_actualenddate",NpgsqlDbType.Date,(object)model.actualenddate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_deadline",NpgsqlDbType.Date,(object)model.deadline??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_healthstatus",NpgsqlDbType.Varchar,(object)model.healthstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectstatus",NpgsqlDbType.Varchar,(object)model.projectstatus??DBNull.Value);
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
public virtual string  Remove_Project(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_Project\"(@pvar_projectid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_projectid",(object)id??DBNull.Value);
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
public virtual JObject Project_List(string tenantid
,string projectname
,string startdate_automatonfrom
,string startdate_automatonto
,string estimatedenddate_automatonfrom
,string estimatedenddate_automatonto
,string actualenddate_automatonfrom
,string actualenddate_automatonto
,string deadline_automatonfrom
,string deadline_automatonto
,string healthstatus
,string projectstatus
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"Project_List\"(@pvar_tenantid,@pvar_projectname,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_estimatedenddate_automatonfrom,@pvar_estimatedenddate_automatonto,@pvar_actualenddate_automatonfrom,@pvar_actualenddate_automatonto,@pvar_deadline_automatonfrom,@pvar_deadline_automatonto,@pvar_healthstatus,@pvar_projectstatus,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectname",(object)projectname??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_estimatedenddate_automatonfrom",(object)estimatedenddate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_estimatedenddate_automatonto",(object)estimatedenddate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_actualenddate_automatonfrom",(object)actualenddate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_actualenddate_automatonto",(object)actualenddate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_deadline_automatonfrom",(object)deadline_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_deadline_automatonto",(object)deadline_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_healthstatus",(object)healthstatus??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectstatus",(object)projectstatus??DBNull.Value);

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
			   
			 
public virtual System.Data.DataTable get_all_Project(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_Project\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable count_of_Project_projectstatus(string tenantid
,string projectname
,string startdate_automatonfrom
,string startdate_automatonto
,string estimatedenddate_automatonfrom
,string estimatedenddate_automatonto
,string actualenddate_automatonfrom
,string actualenddate_automatonto
,string deadline_automatonfrom
,string deadline_automatonto
,string healthstatus
,string projectstatus
)
			  { 
					DataTable dataTable = new DataTable();
                DataSet dataSet = new DataSet(); 

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"count_of_Project_projectstatus\"(@pvar_tenantid,@pvar_projectname,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_estimatedenddate_automatonfrom,@pvar_estimatedenddate_automatonto,@pvar_actualenddate_automatonfrom,@pvar_actualenddate_automatonto,@pvar_deadline_automatonfrom,@pvar_deadline_automatonto,@pvar_healthstatus,@pvar_projectstatus)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectname",(object)projectname??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_estimatedenddate_automatonfrom",(object)estimatedenddate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_estimatedenddate_automatonto",(object)estimatedenddate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_actualenddate_automatonfrom",(object)actualenddate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_actualenddate_automatonto",(object)actualenddate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_deadline_automatonfrom",(object)deadline_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_deadline_automatonto",(object)deadline_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_healthstatus",(object)healthstatus??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectstatus",(object)projectstatus??DBNull.Value);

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
			   
			 
public virtual System.Data.DataTable getById_allinfo_Project(string Projectid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_Project\"(@pvar_projectid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_projectid",(object)Projectid??DBNull.Value);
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
			  
public virtual System.Data.DataTable lookup_Project_projectowner(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Project_projectowner\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable lookup_Project_teammembername(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Project_teammembername\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable lookup_Project_projecttype()
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Project_projecttype\"()", npsql))
						                                    {
                                            
                                                                  
																
																 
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
public virtual System.Data.DataTable lookup_Project_projectcategory()
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Project_projectcategory\"()", npsql))
						                                    {
                                            
                                                                  
																
																 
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


						public virtual System.Data.DataTable lookup_change_Project_projectowner(string ProjectTeamid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
							try
							{
								 	 
                                    using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
									{
										npsql.Open();
										using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_Project_projectowner\"(@pvar_projectteamid)", npsql))
										{
											dbCommand.CommandType = CommandType.Text;
											dbCommand.Parameters.AddWithValue("pvar_projectteamid",NpgsqlDbType.Varchar,(object)ProjectTeamid??DBNull.Value);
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
