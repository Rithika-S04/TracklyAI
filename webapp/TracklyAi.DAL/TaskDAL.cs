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

			    //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:40
			    public class TaskDAL
			    {
					public virtual string db_connectionstring{get;set;}
					
			 	    public TaskDAL(string connectionString)
				    {
						
					    db_connectionstring=connectionString;
				    }
				  
			        public virtual System.Data.DataTable getById_bugdetails(string Taskid)
			 {
					DataTable dataTable=new DataTable();
					DataSet dataSet=new DataSet();
					try
					{
						  
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Task_bugdetails\"(@pvar_taskid)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_taskid",(object)Taskid??DBNull.Value);
								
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

public virtual System.Data.DataTable getById_supportdetails(string Taskid)
			 {
					DataTable dataTable=new DataTable();
					DataSet dataSet=new DataSet();
					try
					{
						  
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Task_supportdetails\"(@pvar_taskid)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_taskid",(object)Taskid??DBNull.Value);
								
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

public virtual System.Data.DataTable getById_checklist(string Taskid)
			 {
					DataTable dataTable=new DataTable();
					DataSet dataSet=new DataSet();
					try
					{
						  
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Task_checklist\"(@pvar_taskid)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_taskid",(object)Taskid??DBNull.Value);
								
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


              public virtual string Add_Task(TaskModel model)
			  { 
				  String ResponseMessage="";
					 
					try{
							 
                            using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					        {
						        npsql.Open();
						        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Add_Task\"(@pvar_taskid,@pvar_tenantid,@pvar_tasknumber,@pvar_project,@pvar_projectdescription,@pvar_projectmodule,@pvar_moduledescription,@pvar_tasktype,@pvar_taskname,@pvar_taskdescription,@pvar_attachment,@pvar_owner,@pvar_startdate,@pvar_duedate,@pvar_priority,@pvar_remindertype,@pvar_reminderwhen,@pvar_choosetime,@pvar_reminderdate,@pvar_notifyuser,@pvar_checklistcount,@pvar_taskstatus,@pvar_linkedtask,@pvar_dependenttask,@pvar_dependencytype,@pvar_bugdetails,@pvar_supportdetails,@pvar_checklist,@pvar_createduser)", npsql))
						        {
                                        dbCommand.CommandType = CommandType.Text;
						            	
								        					dbCommand.Parameters.AddWithValue("pvar_taskid",NpgsqlDbType.Uuid,(object)model.Taskid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_tasknumber",NpgsqlDbType.Varchar,(object)model.tasknumber??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectdescription",NpgsqlDbType.Varchar,(object)model.projectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectmodule",NpgsqlDbType.Uuid,(object)model.projectmodule??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_moduledescription",NpgsqlDbType.Varchar,(object)model.moduledescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_tasktype",NpgsqlDbType.Uuid,(object)model.tasktype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskname",NpgsqlDbType.Varchar,(object)model.taskname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskdescription",NpgsqlDbType.Varchar,(object)model.taskdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_attachment",NpgsqlDbType.Varchar,(object)model.attachment??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_owner",NpgsqlDbType.Uuid,(object)model.owner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_startdate",NpgsqlDbType.Date,(object)model.startdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_duedate",NpgsqlDbType.Date,(object)model.duedate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_priority",NpgsqlDbType.Varchar,(object)model.priority??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_remindertype",NpgsqlDbType.Varchar,(object)model.remindertype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reminderwhen",NpgsqlDbType.Varchar,(object)model.reminderwhen??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_choosetime",NpgsqlDbType.Varchar,(object)model.choosetime??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reminderdate",NpgsqlDbType.Timestamp,(object)model.reminderdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_notifyuser",NpgsqlDbType.Varchar,(object)model.notifyuser??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_checklistcount",NpgsqlDbType.Integer,(object)model.checklistcount??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskstatus",NpgsqlDbType.Varchar,(object)model.taskstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_linkedtask",NpgsqlDbType.Varchar,(object)model.linkedtask??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_dependenttask",NpgsqlDbType.Varchar,(object)model.dependenttask??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_dependencytype",NpgsqlDbType.Varchar,(object)model.dependencytype??DBNull.Value);
if(model.bugdetails !=null  && model.bugdetails.Count >0)
dbCommand.Parameters.AddWithValue("pvar_bugdetails",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.bugdetails));
else
dbCommand.Parameters.AddWithValue("pvar_bugdetails",NpgsqlDbType.Json,DBNull.Value);
if(model.supportdetails !=null  && model.supportdetails.Count >0)
dbCommand.Parameters.AddWithValue("pvar_supportdetails",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.supportdetails));
else
dbCommand.Parameters.AddWithValue("pvar_supportdetails",NpgsqlDbType.Json,DBNull.Value);
if(model.checklist !=null  && model.checklist.Count >0)
dbCommand.Parameters.AddWithValue("pvar_checklist",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.checklist));
else
dbCommand.Parameters.AddWithValue("pvar_checklist",NpgsqlDbType.Json,DBNull.Value);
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
public virtual TaskModel getById_Task(string Taskid)
									 {
										DataTable dataTable = new DataTable();
										DataSet dataSet = new DataSet();
										try{
												 
												using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
												{
													npsql.Open();
													using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_Task\"(@pvar_taskid)", npsql))
													{
														dbCommand.CommandType = CommandType.Text;
														dbCommand.Parameters.AddWithValue("pvar_taskid",(object)Taskid??DBNull.Value);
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
											return ModelConverter.ConvertDataRowToModel<TaskModel>(row);
										}
										else
										{
											return null;
										}
									 }
			 public virtual string  Update_Task(TaskModel model)
			 { 
				 String ResponseMessage="";
					try{
						 	 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Update_Task\"(@pvar_taskid,@pvar_tenantid,@pvar_tasknumber,@pvar_project,@pvar_projectdescription,@pvar_projectmodule,@pvar_moduledescription,@pvar_tasktype,@pvar_taskname,@pvar_taskdescription,@pvar_attachment,@pvar_owner,@pvar_startdate,@pvar_duedate,@pvar_priority,@pvar_remindertype,@pvar_reminderwhen,@pvar_choosetime,@pvar_reminderdate,@pvar_notifyuser,@pvar_checklistcount,@pvar_taskstatus,@pvar_linkedtask,@pvar_dependenttask,@pvar_dependencytype,@pvar_bugdetails,@pvar_supportdetails,@pvar_checklist,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
															dbCommand.Parameters.AddWithValue("pvar_taskid",NpgsqlDbType.Uuid,(object)model.Taskid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_tenantid",NpgsqlDbType.Uuid,(object)model.tenantid??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_tasknumber",NpgsqlDbType.Varchar,(object)model.tasknumber??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_project",NpgsqlDbType.Uuid,(object)model.project??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectdescription",NpgsqlDbType.Varchar,(object)model.projectdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_projectmodule",NpgsqlDbType.Uuid,(object)model.projectmodule??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_moduledescription",NpgsqlDbType.Varchar,(object)model.moduledescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_tasktype",NpgsqlDbType.Uuid,(object)model.tasktype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskname",NpgsqlDbType.Varchar,(object)model.taskname??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskdescription",NpgsqlDbType.Varchar,(object)model.taskdescription??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_attachment",NpgsqlDbType.Varchar,(object)model.attachment??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_owner",NpgsqlDbType.Uuid,(object)model.owner??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_startdate",NpgsqlDbType.Date,(object)model.startdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_duedate",NpgsqlDbType.Date,(object)model.duedate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_priority",NpgsqlDbType.Varchar,(object)model.priority??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_remindertype",NpgsqlDbType.Varchar,(object)model.remindertype??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reminderwhen",NpgsqlDbType.Varchar,(object)model.reminderwhen??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_choosetime",NpgsqlDbType.Varchar,(object)model.choosetime??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_reminderdate",NpgsqlDbType.Timestamp,(object)model.reminderdate??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_notifyuser",NpgsqlDbType.Varchar,(object)model.notifyuser??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_checklistcount",NpgsqlDbType.Integer,(object)model.checklistcount??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_taskstatus",NpgsqlDbType.Varchar,(object)model.taskstatus??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_linkedtask",NpgsqlDbType.Varchar,(object)model.linkedtask??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_dependenttask",NpgsqlDbType.Varchar,(object)model.dependenttask??DBNull.Value);

dbCommand.Parameters.AddWithValue("pvar_dependencytype",NpgsqlDbType.Varchar,(object)model.dependencytype??DBNull.Value);
if(model.bugdetails !=null  && model.bugdetails.Count >0)
dbCommand.Parameters.AddWithValue("pvar_bugdetails",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.bugdetails));
else
dbCommand.Parameters.AddWithValue("pvar_bugdetails",NpgsqlDbType.Json,DBNull.Value);
if(model.supportdetails !=null  && model.supportdetails.Count >0)
dbCommand.Parameters.AddWithValue("pvar_supportdetails",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.supportdetails));
else
dbCommand.Parameters.AddWithValue("pvar_supportdetails",NpgsqlDbType.Json,DBNull.Value);
if(model.checklist !=null  && model.checklist.Count >0)
dbCommand.Parameters.AddWithValue("pvar_checklist",NpgsqlDbType.Json,JsonConvert.SerializeObject(model.checklist));
else
dbCommand.Parameters.AddWithValue("pvar_checklist",NpgsqlDbType.Json,DBNull.Value);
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
public virtual string  Remove_Task(string id,string loginUserID)
			  { 
				  String ResponseMessage="";
					try{ 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"Remove_Task\"(@pvar_taskid,@pvar_modifieduser)", npsql))
								{
										dbCommand.CommandType = CommandType.Text;
										dbCommand.Parameters.AddWithValue("pvar_taskid",(object)id??DBNull.Value);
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
public virtual JObject Custom_Task_List(string tenantid
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"Custom_Task_List\"(@pvar_tenantid,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_duedate_automatonfrom,@pvar_duedate_automatonto,@pvar_priority,@pvar_taskstatus,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonfrom",(object)duedate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonto",(object)duedate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_priority",(object)priority??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_taskstatus",(object)taskstatus??DBNull.Value);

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
			   
			 
public virtual System.Data.DataTable get_all_Task(string tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
			  { 

				    DataTable dataTable = new DataTable();
					DataSet dataSet = new DataSet();

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"get_all_Task\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable count_of_Task_taskstatus(string tenantid
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
)
			  { 
					DataTable dataTable = new DataTable();
                DataSet dataSet = new DataSet(); 

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"count_of_Task_taskstatus\"(@pvar_tenantid,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_duedate_automatonfrom,@pvar_duedate_automatonto,@pvar_priority,@pvar_taskstatus)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonfrom",(object)duedate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonto",(object)duedate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_priority",(object)priority??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_taskstatus",(object)taskstatus??DBNull.Value);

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
			   
			 
public virtual JObject Task_List(string tenantid
,string project
,string projectmodule
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
, int? pagesize=1000 , int? pagenumber=0,string searchterm="",string  sort_fields="")
			  { 
				  object dalResponse = null;
			
					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM\"Task_List\"(@pvar_tenantid,@pvar_project,@pvar_projectmodule,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_duedate_automatonfrom,@pvar_duedate_automatonto,@pvar_priority,@pvar_taskstatus,@pvar_pagesize,@pvar_pagenumber,@pvar_searchterm,@pvar_sort_fields)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_project",(object)project??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectmodule",(object)projectmodule??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonfrom",(object)duedate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonto",(object)duedate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_priority",(object)priority??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_taskstatus",(object)taskstatus??DBNull.Value);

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
			   
			 
public virtual System.Data.DataTable count_of_Task_project(string tenantid
,string project
,string projectmodule
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
)
			  { 
					DataTable dataTable = new DataTable();
                DataSet dataSet = new DataSet(); 

					try{
 
							using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
							{
								npsql.Open();
								using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"count_of_Task_project\"(@pvar_tenantid,@pvar_project,@pvar_projectmodule,@pvar_startdate_automatonfrom,@pvar_startdate_automatonto,@pvar_duedate_automatonfrom,@pvar_duedate_automatonto,@pvar_priority,@pvar_taskstatus)", npsql))
								{
									dbCommand.CommandType = CommandType.Text;
									dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_project",(object)project??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_projectmodule",(object)projectmodule??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonfrom",(object)startdate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_startdate_automatonto",(object)startdate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonfrom",(object)duedate_automatonfrom??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_duedate_automatonto",(object)duedate_automatonto??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_priority",(object)priority??DBNull.Value);
dbCommand.Parameters.AddWithValue("pvar_taskstatus",(object)taskstatus??DBNull.Value);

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
			   
			 
public virtual System.Data.DataTable getById_allinfo_Task(string Taskid)
			 {
				DataSet dataSet=new DataSet();
				DataTable dataTable = new DataTable();
				try{
					     
						using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
						{
							npsql.Open();
							using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"getById_sp_all_Task\"(@pvar_taskid)", npsql))
							{
								dbCommand.CommandType = CommandType.Text;
								dbCommand.Parameters.AddWithValue("pvar_taskid",(object)Taskid??DBNull.Value);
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
			  
public virtual System.Data.DataTable lookup_Task_project(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_project\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Task_projectmodule(String tenantid,String project,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_projectmodule\"(@pvar_tenantid,@pvar_project,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
						                                    {
                                            
                                                                dbCommand.Parameters.AddWithValue("pvar_tenantid",(object)tenantid??DBNull.Value);dbCommand.Parameters.AddWithValue("pvar_project",(object)project??DBNull.Value);  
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
public virtual System.Data.DataTable lookup_Task_tasktype()
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_tasktype\"()", npsql))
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
public virtual System.Data.DataTable lookup_Task_owner(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_owner\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable lookup_Task_notifyuser(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_notifyuser\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable lookup_Task_bugdetails_bug(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_bugdetails_bug\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Task_bugdetails_modules(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_bugdetails_modules\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Task_bugdetails_reportedby(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_bugdetails_reportedby\"(@pvar_tenantid)", npsql))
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
public virtual System.Data.DataTable lookup_Task_supportdetails_support(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_supportdetails_support\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Task_supportdetails_project(String tenantid,string searchterm="", int? pagesize=1000, int? pagenumber=0)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_supportdetails_project\"(@pvar_tenantid,@pvar_searchterm,@pvar_pagesize,@pvar_pagenumber)", npsql))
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
public virtual System.Data.DataTable lookup_Task_checklist_assignedto(String tenantid)
							        {
                                            DataSet dataSet = new DataSet();
									        DataTable dataTable=new DataTable();
									        try{

                                        		        using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
					                                    {
						                                    npsql.Open();
						                                    using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_Task_checklist_assignedto\"(@pvar_tenantid)", npsql))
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


						public virtual System.Data.DataTable lookup_change_Task_projectmodule(string Modulesid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
							try
							{
								 	 
                                    using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
									{
										npsql.Open();
										using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_Task_projectmodule\"(@pvar_modulesid)", npsql))
										{
											dbCommand.CommandType = CommandType.Text;
											dbCommand.Parameters.AddWithValue("pvar_modulesid",NpgsqlDbType.Varchar,(object)Modulesid??DBNull.Value);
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

						public virtual System.Data.DataTable lookup_change_Task_project(string Projectid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
							try
							{
								 	 
                                    using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
									{
										npsql.Open();
										using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_Task_project\"(@pvar_projectid)", npsql))
										{
											dbCommand.CommandType = CommandType.Text;
											dbCommand.Parameters.AddWithValue("pvar_projectid",NpgsqlDbType.Varchar,(object)Projectid??DBNull.Value);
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

public virtual System.Data.DataTable lookup_change_supportdetails_Task_project(string Projectid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
								try
								{
								 
                                         using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
                                        {
	                                        npsql.Open();
	                                        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_supportdetails_Task_project\"(@pvar_projectid)", npsql))
	                                        {
		                                        dbCommand.CommandType = CommandType.Text;
		                                        dbCommand.Parameters.AddWithValue("pvar_projectid",NpgsqlDbType.Varchar,(object)Projectid??DBNull.Value);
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
public virtual System.Data.DataTable lookup_change_supportdetails_Task_support(string SupportRequestid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
								try
								{
								 
                                         using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
                                        {
	                                        npsql.Open();
	                                        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_supportdetails_Task_support\"(@pvar_supportrequestid)", npsql))
	                                        {
		                                        dbCommand.CommandType = CommandType.Text;
		                                        dbCommand.Parameters.AddWithValue("pvar_supportrequestid",NpgsqlDbType.Varchar,(object)SupportRequestid??DBNull.Value);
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
public virtual System.Data.DataTable lookup_change_bugdetails_Task_modules(string Modulesid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
								try
								{
								 
                                         using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
                                        {
	                                        npsql.Open();
	                                        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_bugdetails_Task_modules\"(@pvar_modulesid)", npsql))
	                                        {
		                                        dbCommand.CommandType = CommandType.Text;
		                                        dbCommand.Parameters.AddWithValue("pvar_modulesid",NpgsqlDbType.Varchar,(object)Modulesid??DBNull.Value);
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
public virtual System.Data.DataTable lookup_change_bugdetails_Task_bug(string Bugid)
						{
							DataTable dataTable=new DataTable();
                            DataSet dataSet=new DataSet();
								try
								{
								 
                                         using (NpgsqlConnection npsql = new NpgsqlConnection(db_connectionstring))
                                        {
	                                        npsql.Open();
	                                        using (var dbCommand = new NpgsqlCommand("SELECT * FROM \"lookup_change_bugdetails_Task_bug\"(@pvar_bugid)", npsql))
	                                        {
		                                        dbCommand.CommandType = CommandType.Text;
		                                        dbCommand.Parameters.AddWithValue("pvar_bugid",NpgsqlDbType.Varchar,(object)Bugid??DBNull.Value);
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
