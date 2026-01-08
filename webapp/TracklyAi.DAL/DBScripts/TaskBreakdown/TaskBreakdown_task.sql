CREATE TABLE IF NOT EXISTS TaskBreakdown_task
(
TaskBreakdown_taskid uuid PRIMARY KEY
,TaskBreakdownid uuid REFERENCES TaskBreakdown(TaskBreakdownid)
,record_order int
,estimatedhoursforthetask Varchar(256) NULL
,TaskBreakdown_breakdownandestimation Jsonb
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);


