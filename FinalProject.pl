/* =========================================================
   AI-Driven Youth Wellbeing Needs Analysis
   and Smart Resource Matching System
   Combined Final Project Prolog File
========================================================= */


/* =========================================================
   PART A : FUZZY LOGIC & UNCERTAINTY
========================================================= */


/* =====================================
   FUZZY STRESS MEMBERSHIP FUNCTIONS
===================================== */

stress_level(X, low, 90) :-
    X =< 3.

stress_level(X, medium, 80) :-
    X > 3,
    X =< 6.

stress_level(X, high, 90) :-
    X > 6.


/* =====================================
   FUZZY SOCIAL INTERACTION FUNCTIONS
===================================== */

social_level(X, active, 85) :-
    X >= 7.

social_level(X, moderate, 70) :-
    X >= 4,
    X < 7.

social_level(X, isolated, 90) :-
    X < 4.


/* =====================================
   FUZZY SLEEP QUALITY FUNCTIONS
===================================== */

sleep_level(X, healthy, 85) :-
    X >= 7.

sleep_level(X, moderate, 60) :-
    X >= 5,
    X < 7.

sleep_level(X, poor, 90) :-
    X < 5.


/* =====================================
   FUZZY RISK ANALYSIS SYSTEM
===================================== */

analyze_student(Name, Stress, Social, Sleep) :-

    stress_level(Stress, StressCategory, StressPercent),
    social_level(Social, SocialCategory, SocialPercent),
    sleep_level(Sleep, SleepCategory, SleepPercent),

    nl,
    write('===================================='), nl,
    write('Youth Wellbeing Analysis Result'), nl,
    write('===================================='), nl,

    write('Student Name: '), write(Name), nl,

    write('Stress Level: '),
    write(StressCategory),
    write(' ('), write(StressPercent), write('%)'), nl,

    write('Social Interaction: '),
    write(SocialCategory),
    write(' ('), write(SocialPercent), write('%)'), nl,

    write('Sleep Quality: '),
    write(SleepCategory),
    write(' ('), write(SleepPercent), write('%)'), nl,

    nl,

    (
        StressCategory = high,
        SocialCategory = isolated
        ->

        write('Overall Risk Level: HIGH RISK'), nl,
        write('Recommended Support: Immediate Counselling'), nl

    ;

        (
            StressCategory = medium;
            SocialCategory = isolated;
            SleepCategory = poor
        )
        ->

        write('Overall Risk Level: MEDIUM RISK'), nl,
        write('Recommended Support: Peer Support Programme'), nl

    ;

        write('Overall Risk Level: LOW RISK'), nl,
        write('Recommended Support: Self-Help Resources'), nl
    ).


/* =====================================
   INTERACTIVE FUZZY ANALYSIS SYSTEM
===================================== */

start_system :-

    nl,
    write('===================================='), nl,
    write(' AI-Driven Youth Wellbeing System'), nl,
    write('===================================='), nl,

    nl,

    write('Enter Student Name: '),
    read(Name),

    write('Enter Stress Level (1-10): '),
    read(Stress),

    write('Enter Social Interaction Level (1-10): '),
    read(Social),

    write('Enter Sleep Quality Level (1-10): '),
    read(Sleep),

    analyze_student(Name, Stress, Social, Sleep).


/* =========================================================
   USER RISK FACTS
========================================================= */

high_risk(john).
medium_risk(ali).
low_risk(sara).


/* =========================================================
   PART B : INTELLIGENT AGENTS &
            MULTI-AGENT SYSTEMS
========================================================= */


/* Detection Agent */

detect_risk(john, high).
detect_risk(ali, medium).
detect_risk(sara, low).


/* Planning Agent */

generate_plan(high, counselling_plan).
generate_plan(medium, peer_support_plan).
generate_plan(low, self_help_plan).


/* Support Agent */

allocate_support(counselling_plan, counselling).
allocate_support(peer_support_plan, peer_support).
allocate_support(self_help_plan, self_help_resources).


/* Multi-Agent Workflow */

agent_workflow(User, Support) :-
    detect_risk(User, Risk),
    generate_plan(Risk, Plan),
    allocate_support(Plan, Support).


/* =========================================================
   PART C : GAME AI & MINIMAX
========================================================= */


/* Strategic Support Allocation */

choose_support(User, counselling) :-
    high_risk(User).

choose_support(User, peer_support) :-
    medium_risk(User).

choose_support(User, self_help_resources) :-
    low_risk(User).


/* =========================================================
   PART D : HUMAN-CENTERED AI &
            EXPLAINABLE AI
========================================================= */


/* Explainable AI Decision Output */

explain_decision(john,
'User classified as high risk due to detected stress, social isolation, poor sleep quality, and emotional distress. Immediate counselling and intervention support are recommended.').

explain_decision(ali,
'User classified as medium risk due to moderate stress indicators and social interaction concerns. Peer support and follow-up monitoring are recommended.').

explain_decision(sara,
'User classified as low risk because no severe emotional or behavioural indicators were detected. Self-help resources and self-guided planning are recommended.').


/* =========================================================
   PART E : IoT INTEGRATION
========================================================= */


/* Simulated IoT Sensor Data */

heart_rate(john, high).
sleep_pattern(john, poor).
activity_level(john, low).

heart_rate(ali, moderate).
sleep_pattern(ali, moderate).
activity_level(ali, moderate).

heart_rate(sara, normal).
sleep_pattern(sara, healthy).
activity_level(sara, active).


/* IoT-Based Wellbeing Monitoring */

iot_alert(User, high_alert) :-
    heart_rate(User, high),
    sleep_pattern(User, poor).

iot_alert(User, medium_alert) :-
    heart_rate(User, moderate),
    sleep_pattern(User, moderate).

iot_alert(User, normal_status) :-
    heart_rate(User, normal),
    sleep_pattern(User, healthy).


/* =========================================================
   PART F : AI ETHICS & RESPONSIBLE AI
========================================================= */


/* Ethical Warning Rules */

ethical_warning(User, privacy_sensitive) :-
    high_risk(User).

ethical_warning(User, monitor_bias_risk) :-
    medium_risk(User).

ethical_warning(User, safe_monitoring) :-
    low_risk(User).


/* =========================================================
   SAMPLE TEST QUERIES
========================================================= */

/*

?- start_system.

?- analyze_student(john, 8, 2, 3).

?- analyze_student(ali, 5, 5, 6).

?- analyze_student(sara, 2, 8, 8).

?- agent_workflow(john, Support).

?- choose_support(sara, Support).

?- explain_decision(john, Explanation).

?- iot_alert(john, Alert).

?- ethical_warning(john, Warning).

*/