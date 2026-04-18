set WORKERS ordered; #Set of workers available
set DAYS ordered; #set of days
set SHIFTS ordered; #set of shift
set SLOTS within{DAYS,SHIFTS}; #set of day, shift time slots
set BLOCKS within {SLOTS,SLOTS,SLOTS}; #set of 24 hour time blocks
set WEEKENDS within SLOTS; # set of weekend shifts


#PARAMETERS
param Workers_required{SLOTS}; #number of workers required for each slot

param Hours; #max hours per week per worker
param gamma default 0.1; # weight of the weekend component in the objective function

#VARIABLES
var assign{WORKERS,SLOTS} binary; # assign[worker, day, shift] = 1 assigns worker to a time slot
var weekend{WORKERS} binary; # weekend[worker] = 1 worker is assigned weekend shift
var needed{WORKERS} binary; # needed[worker] = 1

#CONSTAINTS
subject to required_workers{(day,shift) in SLOTS}:
    Workers_required[day,shift]==sum{worker in WORKERS} assign[worker,day,shift]; # assign a sufficient number of workers for each time slot
subject to forty_hour_limit{worker in WORKERS}:
    8*sum{(day,shift) in SLOTS} assign[worker,day,shift]<=Hours; # workers limited to forty hours per week assuming 8 hours per shift
subject to required_rest{worker in WORKERS,(d1,s1,d2,s2,d3,s3) in BLOCKS}:
    assign[worker,d1,s1] + assign[worker,d2,s2] + assign[worker,d3,s3]<=1; # workers are assigned no more than one time slot per 24 time block
subject to is_needed{worker in WORKERS}:
    sum{(day,shift) in SLOTS} assign[worker,day,shift]<=card(SLOTS)*needed[worker]; # determine if a worker is assigned to any shift
subject to is_weekend{worker in WORKERS}:
    6*weekend[worker]>=sum{(day,shift) in WEEKENDS} assign[worker,day,shift]; # determine if a worker is assigned to a weekend shift

    
#OBJECTIVE FUNCTION
minimize workforce:
    sum{worker in WORKERS} ord(worker) * needed[worker]+gamma*sum{worker in WORKERS} ord(worker)*weekend[worker];
