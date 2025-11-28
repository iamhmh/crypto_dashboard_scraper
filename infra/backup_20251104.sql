--
-- PostgreSQL database dump
--

-- Dumped from database version 15.13
-- Dumped by pg_dump version 15.13

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: timescaledb; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS timescaledb WITH SCHEMA public;


--
-- Name: EXTENSION timescaledb; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION timescaledb IS 'Enables scalable inserts and complex queries for time-series data (Community Edition)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _compressed_hypertable_3; Type: TABLE; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TABLE _timescaledb_internal._compressed_hypertable_3 (
);


ALTER TABLE _timescaledb_internal._compressed_hypertable_3 OWNER TO crypto;

--
-- Name: _compressed_hypertable_4; Type: TABLE; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TABLE _timescaledb_internal._compressed_hypertable_4 (
);


ALTER TABLE _timescaledb_internal._compressed_hypertable_4 OWNER TO crypto;

--
-- Name: ohlcv; Type: TABLE; Schema: public; Owner: crypto
--

CREATE TABLE public.ohlcv (
    ts timestamp with time zone NOT NULL,
    symbol text NOT NULL,
    "window" text NOT NULL,
    open double precision,
    high double precision,
    low double precision,
    close double precision,
    volume double precision,
    ticks bigint
);


ALTER TABLE public.ohlcv OWNER TO crypto;

--
-- Name: _hyper_1_1_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TABLE _timescaledb_internal._hyper_1_1_chunk (
    CONSTRAINT constraint_1 CHECK (((ts >= '2025-10-30 00:00:00+00'::timestamp with time zone) AND (ts < '2025-11-06 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.ohlcv);


ALTER TABLE _timescaledb_internal._hyper_1_1_chunk OWNER TO crypto;

--
-- Name: indicators; Type: TABLE; Schema: public; Owner: crypto
--

CREATE TABLE public.indicators (
    ts timestamp with time zone NOT NULL,
    symbol text NOT NULL,
    "window" text NOT NULL,
    sma20 double precision,
    sma50 double precision,
    ema12 double precision,
    ema26 double precision,
    rsi14 double precision,
    vol1h double precision
);


ALTER TABLE public.indicators OWNER TO crypto;

--
-- Name: _hyper_2_2_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TABLE _timescaledb_internal._hyper_2_2_chunk (
    CONSTRAINT constraint_2 CHECK (((ts >= '2025-10-30 00:00:00+00'::timestamp with time zone) AND (ts < '2025-11-06 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.indicators);


ALTER TABLE _timescaledb_internal._hyper_2_2_chunk OWNER TO crypto;

--
-- Data for Name: hypertable; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.hypertable (id, schema_name, table_name, associated_schema_name, associated_table_prefix, num_dimensions, chunk_sizing_func_schema, chunk_sizing_func_name, chunk_target_size, compression_state, compressed_hypertable_id, status) FROM stdin;
3	_timescaledb_internal	_compressed_hypertable_3	_timescaledb_internal	_hyper_3	0	_timescaledb_functions	calculate_chunk_interval	0	2	\N	0
1	public	ohlcv	_timescaledb_internal	_hyper_1	1	_timescaledb_functions	calculate_chunk_interval	0	1	3	0
4	_timescaledb_internal	_compressed_hypertable_4	_timescaledb_internal	_hyper_4	0	_timescaledb_functions	calculate_chunk_interval	0	2	\N	0
2	public	indicators	_timescaledb_internal	_hyper_2	1	_timescaledb_functions	calculate_chunk_interval	0	1	4	0
\.


--
-- Data for Name: chunk; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.chunk (id, hypertable_id, schema_name, table_name, compressed_chunk_id, dropped, status, osm_chunk, creation_time) FROM stdin;
1	1	_timescaledb_internal	_hyper_1_1_chunk	\N	f	0	f	2025-11-04 16:01:42.760643+00
2	2	_timescaledb_internal	_hyper_2_2_chunk	\N	f	0	f	2025-11-04 16:11:29.506994+00
\.


--
-- Data for Name: chunk_column_stats; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.chunk_column_stats (id, hypertable_id, chunk_id, column_name, range_start, range_end, valid) FROM stdin;
\.


--
-- Data for Name: dimension; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.dimension (id, hypertable_id, column_name, column_type, aligned, num_slices, partitioning_func_schema, partitioning_func, interval_length, compress_interval_length, integer_now_func_schema, integer_now_func) FROM stdin;
1	1	ts	timestamp with time zone	t	\N	\N	\N	604800000000	\N	\N	\N
2	2	ts	timestamp with time zone	t	\N	\N	\N	604800000000	\N	\N	\N
\.


--
-- Data for Name: dimension_slice; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.dimension_slice (id, dimension_id, range_start, range_end) FROM stdin;
1	1	1761782400000000	1762387200000000
2	2	1761782400000000	1762387200000000
\.


--
-- Data for Name: chunk_constraint; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.chunk_constraint (chunk_id, dimension_slice_id, constraint_name, hypertable_constraint_name) FROM stdin;
1	1	constraint_1	\N
2	2	constraint_2	\N
\.


--
-- Data for Name: chunk_index; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.chunk_index (chunk_id, index_name, hypertable_id, hypertable_index_name) FROM stdin;
1	_hyper_1_1_chunk_ohlcv_ts_idx	1	ohlcv_ts_idx
1	_hyper_1_1_chunk_idx_ohlcv_sym_ts	1	idx_ohlcv_sym_ts
2	_hyper_2_2_chunk_indicators_ts_idx	2	indicators_ts_idx
2	_hyper_2_2_chunk_ux_indicators	2	ux_indicators
\.


--
-- Data for Name: compression_chunk_size; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.compression_chunk_size (chunk_id, compressed_chunk_id, uncompressed_heap_size, uncompressed_toast_size, uncompressed_index_size, compressed_heap_size, compressed_toast_size, compressed_index_size, numrows_pre_compression, numrows_post_compression, numrows_frozen_immediately) FROM stdin;
\.


--
-- Data for Name: compression_settings; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.compression_settings (relid, compress_relid, segmentby, orderby, orderby_desc, orderby_nullsfirst) FROM stdin;
public.ohlcv	\N	{symbol,window}	{ts}	{t}	{t}
public.indicators	\N	{symbol,window}	{ts}	{t}	{t}
\.


--
-- Data for Name: continuous_agg; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_agg (mat_hypertable_id, raw_hypertable_id, parent_mat_hypertable_id, user_view_schema, user_view_name, partial_view_schema, partial_view_name, direct_view_schema, direct_view_name, materialized_only, finalized) FROM stdin;
\.


--
-- Data for Name: continuous_agg_migrate_plan; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_agg_migrate_plan (mat_hypertable_id, start_ts, end_ts, user_view_definition) FROM stdin;
\.


--
-- Data for Name: continuous_agg_migrate_plan_step; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_agg_migrate_plan_step (mat_hypertable_id, step_id, status, start_ts, end_ts, type, config) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_bucket_function; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_aggs_bucket_function (mat_hypertable_id, bucket_func, bucket_width, bucket_origin, bucket_offset, bucket_timezone, bucket_fixed_width) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_hypertable_invalidation_log; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_aggs_hypertable_invalidation_log (hypertable_id, lowest_modified_value, greatest_modified_value) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_invalidation_threshold; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_aggs_invalidation_threshold (hypertable_id, watermark) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_materialization_invalidation_log; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_aggs_materialization_invalidation_log (materialization_id, lowest_modified_value, greatest_modified_value) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_watermark; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.continuous_aggs_watermark (mat_hypertable_id, watermark) FROM stdin;
\.


--
-- Data for Name: metadata; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.metadata (key, value, include_in_telemetry) FROM stdin;
install_timestamp	2025-11-04 15:38:38.43537+00	t
timescaledb_version	2.21.3	f
exported_uuid	e5d9779c-6dbd-47dd-b06a-af475e661fb9	t
\.


--
-- Data for Name: tablespace; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: crypto
--

COPY _timescaledb_catalog.tablespace (id, hypertable_id, tablespace_name) FROM stdin;
\.


--
-- Data for Name: bgw_job; Type: TABLE DATA; Schema: _timescaledb_config; Owner: crypto
--

COPY _timescaledb_config.bgw_job (id, application_name, schedule_interval, max_runtime, max_retries, retry_period, proc_schema, proc_name, owner, scheduled, fixed_schedule, initial_start, hypertable_id, config, check_schema, check_name, timezone) FROM stdin;
1000	Retention Policy [1000]	1 day	00:05:00	-1	00:05:00	_timescaledb_functions	policy_retention	crypto	t	f	\N	1	{"drop_after": "30 days", "hypertable_id": 1}	_timescaledb_functions	policy_retention_check	\N
1001	Retention Policy [1001]	1 day	00:05:00	-1	00:05:00	_timescaledb_functions	policy_retention	crypto	t	f	\N	2	{"drop_after": "30 days", "hypertable_id": 2}	_timescaledb_functions	policy_retention_check	\N
1002	Columnstore Policy [1002]	12:00:00	00:00:00	-1	01:00:00	_timescaledb_functions	policy_compression	crypto	t	f	\N	1	{"hypertable_id": 1, "compress_after": "7 days"}	_timescaledb_functions	policy_compression_check	\N
1003	Columnstore Policy [1003]	12:00:00	00:00:00	-1	01:00:00	_timescaledb_functions	policy_compression	crypto	t	f	\N	2	{"hypertable_id": 2, "compress_after": "7 days"}	_timescaledb_functions	policy_compression_check	\N
\.


--
-- Data for Name: _compressed_hypertable_3; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: crypto
--

COPY _timescaledb_internal._compressed_hypertable_3  FROM stdin;
\.


--
-- Data for Name: _compressed_hypertable_4; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: crypto
--

COPY _timescaledb_internal._compressed_hypertable_4  FROM stdin;
\.


--
-- Data for Name: _hyper_1_1_chunk; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: crypto
--

COPY _timescaledb_internal._hyper_1_1_chunk (ts, symbol, "window", open, high, low, close, volume, ticks) FROM stdin;
2025-11-04 16:01:00+00	BTC	1 minute	103272	103272	103272	103272	\N	1
2025-11-04 16:01:00+00	ETH	1 minute	3508.11	3508.11	3508.11	3508.11	\N	1
2025-11-04 16:01:00+00	BNB	1 minute	950.84	950.84	950.84	950.84	\N	1
2025-11-04 16:01:00+00	SOL	1 minute	162.42	162.42	162.42	162.42	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	162.42	162.42	162.42	162.42	\N	1
2025-11-04 16:00:00+00	BTC	1 hour	103272	103272	103272	103272	\N	1
2025-11-04 16:00:00+00	BNB	1 hour	950.84	950.84	950.84	950.84	\N	1
2025-11-04 16:00:00+00	ETH	1 hour	3508.11	3508.11	3508.11	3508.11	\N	1
2025-11-04 16:00:00+00	BNB	5 minutes	950.84	950.84	950.84	950.84	\N	1
2025-11-04 16:00:00+00	ETH	5 minutes	3508.11	3508.11	3508.11	3508.11	\N	1
2025-11-04 16:00:00+00	SOL	5 minutes	162.42	162.42	162.42	162.42	\N	1
2025-11-04 16:00:00+00	BTC	5 minutes	103272	103272	103272	103272	\N	1
2025-11-04 16:01:00+00	BTC	1 minute	103272	103272	103272	103272	\N	4
2025-11-04 16:01:00+00	ETH	1 minute	3508.11	3508.11	3508.11	3508.11	\N	4
2025-11-04 16:01:00+00	BNB	1 minute	950.84	950.84	950.84	950.84	\N	4
2025-11-04 16:01:00+00	SOL	1 minute	162.42	162.42	162.42	162.42	\N	4
2025-11-04 16:01:00+00	BTC	1 minute	103272	103272	103272	103272	\N	5
2025-11-04 16:01:00+00	ETH	1 minute	3508.11	3508.11	3508.11	3508.11	\N	5
2025-11-04 16:01:00+00	BNB	1 minute	950.84	950.84	950.84	950.84	\N	5
2025-11-04 16:01:00+00	SOL	1 minute	162.42	162.42	162.42	162.42	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	162.42	162.42	162.42	162.42	\N	5
2025-11-04 16:00:00+00	BTC	1 hour	103272	103272	103272	103272	\N	5
2025-11-04 16:00:00+00	BNB	1 hour	950.84	950.84	950.84	950.84	\N	5
2025-11-04 16:00:00+00	ETH	1 hour	3508.11	3508.11	3508.11	3508.11	\N	5
2025-11-04 16:00:00+00	BNB	5 minutes	950.84	950.84	950.84	950.84	\N	5
2025-11-04 16:00:00+00	ETH	5 minutes	3508.11	3508.11	3508.11	3508.11	\N	5
2025-11-04 16:00:00+00	SOL	5 minutes	162.42	162.42	162.42	162.42	\N	5
2025-11-04 16:00:00+00	BTC	5 minutes	103272	103272	103272	103272	\N	5
2025-11-04 16:01:00+00	BTC	1 minute	103272	103272	103272	103272	\N	4
2025-11-04 16:01:00+00	ETH	1 minute	3508.11	3508.11	3508.11	3508.11	\N	4
2025-11-04 16:01:00+00	BNB	1 minute	950.84	950.84	950.84	950.84	\N	4
2025-11-04 16:01:00+00	SOL	1 minute	162.42	162.42	162.42	162.42	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	162.42	162.42	162.18	162.18	\N	12
2025-11-04 16:00:00+00	BTC	1 hour	103272	103376	103272	103376	\N	12
2025-11-04 16:00:00+00	BNB	1 hour	950.84	951.72	950.84	951.72	\N	12
2025-11-04 16:00:00+00	ETH	1 hour	3508.11	3513.78	3508.11	3513.78	\N	12
2025-11-04 16:10:00+00	SOL	5 minutes	161.97	161.97	161.97	161.97	\N	1
2025-11-04 16:10:00+00	BTC	5 minutes	103215	103215	103215	103215	\N	1
2025-11-04 16:10:00+00	BNB	5 minutes	951.6	951.6	951.6	951.6	\N	1
2025-11-04 16:10:00+00	ETH	5 minutes	3506.93	3506.93	3506.93	3506.93	\N	1
2025-11-04 16:10:00+00	SOL	1 minute	161.97	161.97	161.97	161.97	\N	3
2025-11-04 16:10:00+00	BNB	1 minute	951.6	951.6	951.6	951.6	\N	3
2025-11-04 16:10:00+00	BTC	1 minute	103215	103215	103215	103215	\N	3
2025-11-04 16:10:00+00	ETH	1 minute	3506.93	3506.93	3506.93	3506.93	\N	3
2025-11-04 16:00:00+00	SOL	1 hour	161.97	161.97	161.97	161.97	\N	4
2025-11-04 16:00:00+00	BTC	1 hour	103215	103215	103215	103215	\N	4
2025-11-04 16:00:00+00	BNB	1 hour	951.6	951.6	951.6	951.6	\N	4
2025-11-04 16:00:00+00	ETH	1 hour	3506.93	3506.93	3506.93	3506.93	\N	4
2025-11-04 16:10:00+00	SOL	1 minute	161.97	161.97	161.97	161.97	\N	5
2025-11-04 16:10:00+00	BNB	1 minute	951.6	951.6	951.6	951.6	\N	5
2025-11-04 16:10:00+00	BTC	1 minute	103215	103215	103215	103215	\N	5
2025-11-04 16:10:00+00	ETH	1 minute	3506.93	3506.93	3506.93	3506.93	\N	5
2025-11-04 16:10:00+00	SOL	5 minutes	161.97	161.97	161.97	161.97	\N	5
2025-11-04 16:10:00+00	BTC	5 minutes	103215	103215	103215	103215	\N	5
2025-11-04 16:10:00+00	BNB	5 minutes	951.6	951.6	951.6	951.6	\N	5
2025-11-04 16:10:00+00	ETH	5 minutes	3506.93	3506.93	3506.93	3506.93	\N	5
2025-11-04 16:10:00+00	SOL	1 minute	161.97	161.97	161.97	161.97	\N	5
2025-11-04 16:10:00+00	BNB	1 minute	951.6	951.6	951.6	951.6	\N	5
2025-11-04 16:10:00+00	BTC	1 minute	103215	103215	103215	103215	\N	5
2025-11-04 16:10:00+00	ETH	1 minute	3506.93	3506.93	3506.93	3506.93	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	161.97	161.97	161.97	161.97	\N	5
2025-11-04 16:00:00+00	BTC	1 hour	103215	103215	103215	103215	\N	5
2025-11-04 16:00:00+00	BNB	1 hour	951.6	951.6	951.6	951.6	\N	5
2025-11-04 16:00:00+00	ETH	1 hour	3506.93	3506.93	3506.93	3506.93	\N	5
2025-11-04 16:11:00+00	BTC	1 minute	103225	103225	103225	103225	\N	1
2025-11-04 16:11:00+00	SOL	1 minute	161.93	161.93	161.93	161.93	\N	1
2025-11-04 16:11:00+00	ETH	1 minute	3504.1	3504.1	3504.1	3504.1	\N	1
2025-11-04 16:11:00+00	BNB	1 minute	950.92	950.92	950.92	950.92	\N	1
2025-11-04 16:10:00+00	SOL	5 minutes	161.97	161.97	161.93	161.93	\N	6
2025-11-04 16:10:00+00	BTC	5 minutes	103215	103225	103215	103225	\N	6
2025-11-04 16:10:00+00	BNB	5 minutes	951.6	951.6	950.92	950.92	\N	6
2025-11-04 16:10:00+00	ETH	5 minutes	3506.93	3506.93	3504.1	3504.1	\N	6
2025-11-04 16:11:00+00	BTC	1 minute	103225	103225	103225	103225	\N	2
2025-11-04 16:11:00+00	SOL	1 minute	161.93	161.93	161.93	161.93	\N	2
2025-11-04 16:11:00+00	ETH	1 minute	3504.1	3504.1	3504.1	3504.1	\N	2
2025-11-04 16:11:00+00	BNB	1 minute	950.92	950.92	950.92	950.92	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	161.97	161.97	161.93	161.93	\N	8
2025-11-04 16:00:00+00	BTC	1 hour	103215	103225	103215	103225	\N	8
2025-11-04 16:00:00+00	BNB	1 hour	951.6	951.6	950.92	950.92	\N	8
2025-11-04 16:00:00+00	ETH	1 hour	3506.93	3506.93	3504.1	3504.1	\N	8
2025-11-04 16:10:00+00	SOL	5 minutes	161.97	161.97	161.93	161.93	\N	10
2025-11-04 16:10:00+00	BTC	5 minutes	103215	103225	103215	103225	\N	10
2025-11-04 16:10:00+00	BNB	5 minutes	951.6	951.6	950.92	950.92	\N	10
2025-11-04 16:10:00+00	ETH	5 minutes	3506.93	3506.93	3504.1	3504.1	\N	10
2025-11-04 16:11:00+00	BTC	1 minute	103225	103225	103225	103225	\N	5
2025-11-04 16:11:00+00	SOL	1 minute	161.93	161.93	161.93	161.93	\N	5
2025-11-04 16:11:00+00	ETH	1 minute	3504.1	3504.1	3504.1	3504.1	\N	5
2025-11-04 16:11:00+00	BNB	1 minute	950.92	950.92	950.92	950.92	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	161.97	161.97	161.93	161.93	\N	10
2025-11-04 16:00:00+00	BTC	1 hour	103215	103225	103215	103225	\N	10
2025-11-04 16:00:00+00	BNB	1 hour	951.6	951.6	950.92	950.92	\N	10
2025-11-04 16:00:00+00	ETH	1 hour	3506.93	3506.93	3504.1	3504.1	\N	10
2025-11-04 16:11:00+00	BTC	1 minute	103225	103225	103225	103225	\N	5
2025-11-04 16:11:00+00	SOL	1 minute	161.93	161.93	161.93	161.93	\N	5
2025-11-04 16:11:00+00	ETH	1 minute	3504.1	3504.1	3504.1	3504.1	\N	5
2025-11-04 16:11:00+00	BNB	1 minute	950.92	950.92	950.92	950.92	\N	5
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	\N	1
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	\N	1
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	\N	1
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.4	160.4	160.4	\N	1
2025-11-04 16:00:00+00	BTC	1 hour	102699	102699	102699	102699	\N	1
2025-11-04 16:00:00+00	BNB	1 hour	942.23	942.23	942.23	942.23	\N	1
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3473.05	3473.05	3473.05	\N	1
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	\N	1
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	\N	1
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	\N	1
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	\N	1
2025-11-04 16:25:00+00	BTC	5 minutes	102699	102699	102699	102699	\N	1
2025-11-04 16:25:00+00	ETH	5 minutes	3473.05	3473.05	3473.05	3473.05	\N	1
2025-11-04 16:25:00+00	BNB	5 minutes	942.23	942.23	942.23	942.23	\N	1
2025-11-04 16:25:00+00	SOL	5 minutes	160.4	160.4	160.4	160.4	\N	1
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	\N	2
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	\N	2
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	\N	2
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.4	160.4	160.4	\N	4
2025-11-04 16:00:00+00	BTC	1 hour	102699	102699	102699	102699	\N	4
2025-11-04 16:00:00+00	BNB	1 hour	942.23	942.23	942.23	942.23	\N	4
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3473.05	3473.05	3473.05	\N	4
2025-11-04 16:25:00+00	BTC	5 minutes	102699	102699	102699	102699	\N	5
2025-11-04 16:25:00+00	ETH	5 minutes	3473.05	3473.05	3473.05	3473.05	\N	5
2025-11-04 16:25:00+00	BNB	5 minutes	942.23	942.23	942.23	942.23	\N	5
2025-11-04 16:25:00+00	SOL	5 minutes	160.4	160.4	160.4	160.4	\N	5
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	\N	5
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	\N	5
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	\N	5
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.4	160.4	160.4	\N	5
2025-11-04 16:00:00+00	BTC	1 hour	102699	102699	102699	102699	\N	5
2025-11-04 16:00:00+00	BNB	1 hour	942.23	942.23	942.23	942.23	\N	5
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3473.05	3473.05	3473.05	\N	5
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	\N	5
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	\N	5
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	\N	5
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	\N	5
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	942.56	942.56	942.56	\N	1
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.45	160.45	160.45	\N	1
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3474.18	3474.18	3474.18	\N	1
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102689	102689	102689	\N	1
2025-11-04 16:30:00+00	BTC	1 minute	102689	102689	102689	102689	\N	2
2025-11-04 16:30:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	\N	2
2025-11-04 16:30:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	\N	2
2025-11-04 16:30:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.45	160.4	160.45	\N	8
2025-11-04 16:00:00+00	BTC	1 hour	102699	102699	102689	102689	\N	8
2025-11-04 16:00:00+00	BNB	1 hour	942.23	942.56	942.23	942.56	\N	8
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3474.18	3473.05	3474.18	\N	8
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	942.56	942.56	942.56	\N	6
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.45	160.45	160.45	\N	6
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3474.18	3474.18	3474.18	\N	6
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102689	102689	102689	\N	6
2025-11-04 16:31:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	\N	4
2025-11-04 16:31:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	\N	4
2025-11-04 16:31:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	\N	4
2025-11-04 16:31:00+00	BTC	1 minute	102689	102689	102689	102689	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.45	160.4	160.45	\N	11
2025-11-04 16:00:00+00	BTC	1 hour	102699	102699	102689	102689	\N	11
2025-11-04 16:00:00+00	BNB	1 hour	942.23	942.56	942.23	942.56	\N	11
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3474.18	3473.05	3474.18	\N	11
2025-11-04 16:30:00+00	BTC	1 minute	102689	102689	102689	102689	\N	2
2025-11-04 16:31:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	\N	4
2025-11-04 16:31:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	\N	4
2025-11-04 16:31:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	\N	4
2025-11-04 16:31:00+00	BTC	1 minute	102689	102689	102689	102689	\N	4
2025-11-04 16:30:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	\N	2
2025-11-04 16:30:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	\N	2
2025-11-04 16:30:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	\N	2
2025-11-04 16:32:00+00	ETH	1 minute	3478.23	3478.23	3478.23	3478.23	\N	1
2025-11-04 16:32:00+00	BTC	1 minute	102735	102735	102735	102735	\N	1
2025-11-04 16:32:00+00	BNB	1 minute	943.36	943.36	943.36	943.36	\N	1
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	943.36	942.56	943.36	\N	7
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3478.23	3474.18	3478.23	\N	7
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102735	102689	102735	\N	7
2025-11-04 16:00:00+00	BTC	1 hour	102699	102735	102689	102735	\N	12
2025-11-04 16:00:00+00	BNB	1 hour	942.23	943.36	942.23	943.36	\N	12
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3478.23	3473.05	3478.23	\N	12
2025-11-04 16:32:00+00	ETH	1 minute	3478.23	3478.23	3478.23	3478.23	\N	3
2025-11-04 16:32:00+00	BTC	1 minute	102735	102735	102735	102735	\N	3
2025-11-04 16:32:00+00	BNB	1 minute	943.36	943.36	943.36	943.36	\N	3
2025-11-04 16:32:00+00	SOL	1 minute	160.55	160.55	160.55	160.55	\N	3
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	943.36	942.56	943.36	\N	10
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.55	160.45	160.55	\N	10
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3478.23	3474.18	3478.23	\N	10
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102735	102689	102735	\N	10
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.55	160.4	160.55	\N	16
2025-11-04 16:00:00+00	BTC	1 hour	102699	102735	102689	102735	\N	16
2025-11-04 16:00:00+00	BNB	1 hour	942.23	943.36	942.23	943.36	\N	16
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3478.23	3473.05	3478.23	\N	16
2025-11-04 16:32:00+00	ETH	1 minute	3478.23	3478.23	3478.23	3478.23	\N	5
2025-11-04 16:32:00+00	BTC	1 minute	102735	102735	102735	102735	\N	5
2025-11-04 16:32:00+00	BNB	1 minute	943.36	943.36	943.36	943.36	\N	5
2025-11-04 16:32:00+00	SOL	1 minute	160.55	160.55	160.55	160.55	\N	5
2025-11-04 16:32:00+00	ETH	1 minute	3478.23	3478.23	3478.23	3478.23	\N	5
2025-11-04 16:32:00+00	BTC	1 minute	102735	102735	102735	102735	\N	5
2025-11-04 16:32:00+00	BNB	1 minute	943.36	943.36	943.36	943.36	\N	5
2025-11-04 16:32:00+00	SOL	1 minute	160.55	160.55	160.55	160.55	\N	5
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	943.36	942.56	943.36	\N	11
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.55	160.45	160.55	\N	11
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3478.23	3474.18	3478.23	\N	11
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102735	102689	102735	\N	11
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	944.31	942.56	944.31	\N	12
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.61	160.45	160.61	\N	12
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3481.47	3474.18	3481.47	\N	12
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102831	102689	102831	\N	12
2025-11-04 16:33:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	1
2025-11-04 16:33:00+00	BTC	1 minute	102831	102831	102831	102831	\N	1
2025-11-04 16:33:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	1
2025-11-04 16:33:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.61	\N	17
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102689	102831	\N	17
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	942.23	944.31	\N	17
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3481.47	\N	17
2025-11-04 16:33:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	2
2025-11-04 16:34:00+00	BTC	1 minute	102831	102831	102831	102831	\N	1
2025-11-04 16:34:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	1
2025-11-04 16:33:00+00	BTC	1 minute	102831	102831	102831	102831	\N	2
2025-11-04 16:34:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	1
2025-11-04 16:33:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	2
2025-11-04 16:33:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	2
2025-11-04 16:34:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	1
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	944.31	942.56	944.31	\N	15
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.61	160.45	160.61	\N	15
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3481.47	3474.18	3481.47	\N	15
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102831	102689	102831	\N	15
2025-11-04 16:33:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	2
2025-11-04 16:34:00+00	BTC	1 minute	102831	102831	102831	102831	\N	3
2025-11-04 16:34:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	3
2025-11-04 16:33:00+00	BTC	1 minute	102831	102831	102831	102831	\N	2
2025-11-04 16:34:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	3
2025-11-04 16:33:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	2
2025-11-04 16:33:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	2
2025-11-04 16:34:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	3
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.61	\N	22
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102689	102831	\N	22
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	942.23	944.31	\N	22
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3481.47	\N	22
2025-11-04 16:30:00+00	BNB	5 minutes	942.56	944.31	942.56	944.31	\N	17
2025-11-04 16:30:00+00	SOL	5 minutes	160.45	160.61	160.45	160.61	\N	17
2025-11-04 16:30:00+00	ETH	5 minutes	3474.18	3481.47	3474.18	3481.47	\N	17
2025-11-04 16:30:00+00	BTC	5 minutes	102689	102831	102689	102831	\N	17
2025-11-04 16:34:00+00	BTC	1 minute	102831	102831	102831	102831	\N	4
2025-11-04 16:34:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	4
2025-11-04 16:34:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	4
2025-11-04 16:34:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	4
2025-11-04 16:34:00+00	BTC	1 minute	102831	102831	102831	102831	\N	4
2025-11-04 16:34:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	\N	4
2025-11-04 16:34:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	\N	4
2025-11-04 16:34:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.6	\N	23
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102689	102765	\N	23
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	942.23	942.29	\N	23
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3477.9	\N	23
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102765	102765	\N	1
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	942.29	942.29	\N	1
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3477.9	3477.9	\N	1
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.6	160.6	160.6	\N	1
2025-11-04 16:35:00+00	BNB	1 minute	942.29	942.29	942.29	942.29	\N	1
2025-11-04 16:35:00+00	BTC	1 minute	102765	102765	102765	102765	\N	1
2025-11-04 16:35:00+00	SOL	1 minute	160.6	160.6	160.6	160.6	\N	1
2025-11-04 16:35:00+00	ETH	1 minute	3477.9	3477.9	3477.9	3477.9	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.6	\N	24
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102689	102765	\N	24
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	942.23	942.29	\N	24
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3477.9	\N	24
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102765	102765	\N	3
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	942.29	942.29	\N	3
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3477.9	3477.9	\N	3
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.6	160.6	160.6	\N	3
2025-11-04 16:35:00+00	BNB	1 minute	942.29	942.29	942.29	942.29	\N	4
2025-11-04 16:35:00+00	BTC	1 minute	102765	102765	102765	102765	\N	4
2025-11-04 16:35:00+00	SOL	1 minute	160.6	160.6	160.6	160.6	\N	4
2025-11-04 16:35:00+00	ETH	1 minute	3477.9	3477.9	3477.9	3477.9	\N	4
2025-11-04 16:35:00+00	BNB	1 minute	942.29	942.29	942.29	942.29	\N	5
2025-11-04 16:35:00+00	BTC	1 minute	102765	102765	102765	102765	\N	5
2025-11-04 16:35:00+00	SOL	1 minute	160.6	160.6	160.6	160.6	\N	5
2025-11-04 16:35:00+00	ETH	1 minute	3477.9	3477.9	3477.9	3477.9	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.6	\N	27
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102689	102765	\N	27
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	942.23	942.29	\N	27
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3477.9	\N	27
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102765	102765	\N	5
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	942.29	942.29	\N	5
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3477.9	3477.9	\N	5
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.6	160.6	160.6	\N	5
2025-11-04 16:35:00+00	BNB	1 minute	942.29	942.29	942.29	942.29	\N	5
2025-11-04 16:35:00+00	BTC	1 minute	102765	102765	102765	102765	\N	5
2025-11-04 16:35:00+00	SOL	1 minute	160.6	160.6	160.6	160.6	\N	5
2025-11-04 16:35:00+00	ETH	1 minute	3477.9	3477.9	3477.9	3477.9	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.59	\N	28
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102649	\N	28
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.61	941.61	\N	28
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3474.37	\N	28
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102649	\N	6
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	941.61	941.61	\N	6
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3474.37	3474.37	\N	6
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.6	160.59	160.59	\N	6
2025-11-04 16:36:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	\N	1
2025-11-04 16:36:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	\N	1
2025-11-04 16:36:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	\N	1
2025-11-04 16:36:00+00	BTC	1 minute	102649	102649	102649	102649	\N	1
2025-11-04 16:37:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	\N	3
2025-11-04 16:36:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	\N	1
2025-11-04 16:36:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	\N	1
2025-11-04 16:36:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	\N	1
2025-11-04 16:37:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	\N	3
2025-11-04 16:36:00+00	BTC	1 minute	102649	102649	102649	102649	\N	1
2025-11-04 16:37:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	\N	3
2025-11-04 16:37:00+00	BTC	1 minute	102649	102649	102649	102649	\N	3
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.59	\N	32
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102649	\N	32
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.61	941.61	\N	32
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3474.37	\N	32
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102649	\N	11
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	941.61	941.61	\N	11
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3474.37	3474.37	\N	11
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.6	160.59	160.59	\N	11
2025-11-04 16:37:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	\N	5
2025-11-04 16:37:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	\N	5
2025-11-04 16:37:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	\N	5
2025-11-04 16:37:00+00	BTC	1 minute	102649	102649	102649	102649	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.61	160.4	160.59	\N	33
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102649	\N	33
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.61	941.61	\N	33
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3474.37	\N	33
2025-11-04 16:37:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	\N	5
2025-11-04 16:37:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	\N	5
2025-11-04 16:37:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	\N	5
2025-11-04 16:37:00+00	BTC	1 minute	102649	102649	102649	102649	\N	5
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102682	\N	34
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3473.4	\N	34
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102682	\N	12
2025-11-04 16:38:00+00	BTC	1 minute	102682	102682	102682	102682	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.67	\N	36
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102682	\N	36
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.61	941.84	\N	36
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3473.4	\N	36
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102682	\N	15
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	941.61	941.84	\N	15
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3473.4	3473.4	\N	15
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.67	160.59	160.67	\N	15
2025-11-04 16:38:00+00	BTC	1 minute	102682	102682	102682	102682	\N	5
2025-11-04 16:38:00+00	SOL	1 minute	160.67	160.67	160.67	160.67	\N	5
2025-11-04 16:38:00+00	ETH	1 minute	3473.4	3473.4	3473.4	3473.4	\N	5
2025-11-04 16:38:00+00	BNB	1 minute	941.84	941.84	941.84	941.84	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.67	\N	38
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102682	\N	38
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.61	941.84	\N	38
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3473.05	3473.4	\N	38
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102682	\N	16
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	941.61	941.84	\N	16
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3473.4	3473.4	\N	16
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.67	160.59	160.67	\N	16
2025-11-04 16:38:00+00	BTC	1 minute	102682	102682	102682	102682	\N	5
2025-11-04 16:38:00+00	SOL	1 minute	160.67	160.67	160.67	160.67	\N	5
2025-11-04 16:38:00+00	ETH	1 minute	3473.4	3473.4	3473.4	3473.4	\N	5
2025-11-04 16:38:00+00	BNB	1 minute	941.84	941.84	941.84	941.84	\N	5
2025-11-04 16:35:00+00	BTC	5 minutes	102765	102765	102649	102674	\N	17
2025-11-04 16:35:00+00	BNB	5 minutes	942.29	942.29	941.05	941.05	\N	17
2025-11-04 16:35:00+00	ETH	5 minutes	3477.9	3477.9	3467.43	3467.43	\N	17
2025-11-04 16:35:00+00	SOL	5 minutes	160.6	160.67	160.59	160.63	\N	17
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.63	\N	39
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102674	\N	39
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.05	941.05	\N	39
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3467.43	3467.43	\N	39
2025-11-04 16:39:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	\N	1
2025-11-04 16:39:00+00	BTC	1 minute	102674	102674	102674	102674	\N	1
2025-11-04 16:39:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	\N	1
2025-11-04 16:39:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	\N	1
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.63	160.63	\N	2
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3467.43	3467.43	\N	2
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102674	102674	102674	\N	2
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	941.05	941.05	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.63	\N	42
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102674	\N	42
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.05	941.05	\N	42
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3467.43	3467.43	\N	42
2025-11-04 16:40:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	\N	4
2025-11-04 16:40:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	\N	4
2025-11-04 16:40:00+00	BTC	1 minute	102674	102674	102674	102674	\N	4
2025-11-04 16:40:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	\N	4
2025-11-04 16:39:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	\N	1
2025-11-04 16:40:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	\N	5
2025-11-04 16:40:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	\N	5
2025-11-04 16:39:00+00	BTC	1 minute	102674	102674	102674	102674	\N	1
2025-11-04 16:40:00+00	BTC	1 minute	102674	102674	102674	102674	\N	5
2025-11-04 16:39:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	\N	1
2025-11-04 16:39:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	\N	1
2025-11-04 16:40:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	\N	5
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.63	160.63	\N	5
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3467.43	3467.43	\N	5
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102674	102674	102674	\N	5
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	941.05	941.05	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.63	\N	44
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102674	\N	44
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	941.05	941.05	\N	44
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3467.43	3467.43	\N	44
2025-11-04 16:40:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	\N	5
2025-11-04 16:40:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	\N	5
2025-11-04 16:40:00+00	BTC	1 minute	102674	102674	102674	102674	\N	5
2025-11-04 16:40:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	\N	5
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.42	160.42	\N	6
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3464.95	3464.95	\N	6
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102700	102674	102700	\N	6
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	940.63	940.63	\N	6
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.42	\N	45
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102700	\N	45
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	940.63	940.63	\N	45
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3464.95	3464.95	\N	45
2025-11-04 16:41:00+00	SOL	1 minute	160.42	160.42	160.42	160.42	\N	1
2025-11-04 16:41:00+00	BNB	1 minute	940.63	940.63	940.63	940.63	\N	1
2025-11-04 16:41:00+00	BTC	1 minute	102700	102700	102700	102700	\N	1
2025-11-04 16:41:00+00	ETH	1 minute	3464.95	3464.95	3464.95	3464.95	\N	1
2025-11-04 16:41:00+00	SOL	1 minute	160.42	160.42	160.42	160.42	\N	5
2025-11-04 16:41:00+00	BNB	1 minute	940.63	940.63	940.63	940.63	\N	5
2025-11-04 16:41:00+00	BTC	1 minute	102700	102700	102700	102700	\N	5
2025-11-04 16:41:00+00	ETH	1 minute	3464.95	3464.95	3464.95	3464.95	\N	5
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.42	160.42	\N	10
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3464.95	3464.95	\N	10
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102700	102674	102700	\N	10
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	940.63	940.63	\N	10
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.4	160.42	\N	49
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102700	\N	49
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	940.63	940.63	\N	49
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3464.95	3464.95	\N	49
2025-11-04 16:41:00+00	SOL	1 minute	160.42	160.42	160.42	160.42	\N	5
2025-11-04 16:41:00+00	BNB	1 minute	940.63	940.63	940.63	940.63	\N	5
2025-11-04 16:41:00+00	BTC	1 minute	102700	102700	102700	102700	\N	5
2025-11-04 16:41:00+00	ETH	1 minute	3464.95	3464.95	3464.95	3464.95	\N	5
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.36	160.36	\N	11
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3463.52	3463.52	\N	11
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102739	102674	102739	\N	11
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	940.35	940.35	\N	11
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.36	160.36	\N	50
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102739	\N	50
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	940.35	940.35	\N	50
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3463.52	3463.52	\N	50
2025-11-04 16:43:00+00	BNB	1 minute	940.35	940.35	940.35	940.35	\N	1
2025-11-04 16:43:00+00	BTC	1 minute	102739	102739	102739	102739	\N	1
2025-11-04 16:43:00+00	SOL	1 minute	160.36	160.36	160.36	160.36	\N	1
2025-11-04 16:43:00+00	ETH	1 minute	3463.52	3463.52	3463.52	3463.52	\N	1
2025-11-04 16:43:00+00	BNB	1 minute	940.35	940.35	940.35	940.35	\N	3
2025-11-04 16:43:00+00	BTC	1 minute	102739	102739	102739	102739	\N	3
2025-11-04 16:43:00+00	SOL	1 minute	160.36	160.36	160.36	160.36	\N	3
2025-11-04 16:43:00+00	ETH	1 minute	3463.52	3463.52	3463.52	3463.52	\N	3
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.36	160.36	\N	15
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3463.52	3463.52	\N	15
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102739	102674	102739	\N	15
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	940.35	940.35	\N	15
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.36	160.36	\N	54
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102739	\N	54
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	940.35	940.35	\N	54
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3463.52	3463.52	\N	54
2025-11-04 16:43:00+00	BNB	1 minute	940.35	940.35	940.35	940.35	\N	5
2025-11-04 16:43:00+00	BTC	1 minute	102739	102739	102739	102739	\N	5
2025-11-04 16:43:00+00	SOL	1 minute	160.36	160.36	160.36	160.36	\N	5
2025-11-04 16:43:00+00	ETH	1 minute	3463.52	3463.52	3463.52	3463.52	\N	5
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	\N	1
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	\N	1
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102757	102674	102757	\N	16
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102757	\N	55
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3463.52	3464.25	\N	55
2025-11-04 16:43:00+00	BNB	1 minute	940.35	940.35	940.35	940.35	\N	5
2025-11-04 16:44:00+00	SOL	1 minute	160.24	160.24	160.24	160.24	\N	2
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	\N	2
2025-11-04 16:43:00+00	BTC	1 minute	102739	102739	102739	102739	\N	5
2025-11-04 16:43:00+00	SOL	1 minute	160.36	160.36	160.36	160.36	\N	5
2025-11-04 16:43:00+00	ETH	1 minute	3463.52	3463.52	3463.52	3463.52	\N	5
2025-11-04 16:44:00+00	BNB	1 minute	938.9	938.9	938.9	938.9	\N	2
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	\N	2
2025-11-04 16:44:00+00	SOL	1 minute	160.24	160.24	160.24	160.24	\N	2
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	\N	2
2025-11-04 16:44:00+00	BNB	1 minute	938.9	938.9	938.9	938.9	\N	2
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	\N	2
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.24	160.24	\N	19
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3463.52	3464.25	\N	19
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102757	102674	102757	\N	19
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	938.9	938.9	\N	19
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	160.24	160.24	\N	59
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102757	\N	59
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	938.9	938.9	\N	59
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3463.52	3464.25	\N	59
2025-11-04 16:44:00+00	SOL	1 minute	160.24	160.24	160.24	160.24	\N	5
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	\N	5
2025-11-04 16:44:00+00	BNB	1 minute	938.9	938.9	938.9	938.9	\N	5
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	\N	5
2025-11-04 16:40:00+00	SOL	5 minutes	160.63	160.63	160.24	160.24	\N	20
2025-11-04 16:40:00+00	ETH	5 minutes	3467.43	3467.43	3463.52	3464.25	\N	20
2025-11-04 16:40:00+00	BTC	5 minutes	102674	102757	102674	102757	\N	20
2025-11-04 16:40:00+00	BNB	5 minutes	941.05	941.05	938.9	938.9	\N	20
2025-11-04 16:44:00+00	SOL	1 minute	160.24	160.24	160.24	160.24	\N	5
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	\N	5
2025-11-04 16:44:00+00	BNB	1 minute	938.9	938.9	938.9	938.9	\N	5
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.93	159.93	\N	60
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102684	\N	60
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	936.95	936.95	\N	60
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3460.93	3460.93	\N	60
2025-11-04 16:46:00+00	SOL	1 minute	159.93	159.93	159.93	159.93	\N	1
2025-11-04 16:46:00+00	BNB	1 minute	936.95	936.95	936.95	936.95	\N	1
2025-11-04 16:46:00+00	BTC	1 minute	102684	102684	102684	102684	\N	1
2025-11-04 16:46:00+00	ETH	1 minute	3460.93	3460.93	3460.93	3460.93	\N	1
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102684	102684	\N	2
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	936.95	936.95	\N	2
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3460.93	3460.93	\N	2
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.93	159.93	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.93	159.93	\N	64
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102684	\N	64
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	936.95	936.95	\N	64
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3460.93	3460.93	\N	64
2025-11-04 16:46:00+00	SOL	1 minute	159.93	159.93	159.93	159.93	\N	5
2025-11-04 16:46:00+00	BNB	1 minute	936.95	936.95	936.95	936.95	\N	5
2025-11-04 16:46:00+00	BTC	1 minute	102684	102684	102684	102684	\N	5
2025-11-04 16:46:00+00	ETH	1 minute	3460.93	3460.93	3460.93	3460.93	\N	5
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102684	102684	\N	5
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	936.95	936.95	\N	5
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3460.93	3460.93	\N	5
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.93	159.93	\N	5
2025-11-04 16:46:00+00	SOL	1 minute	159.93	159.93	159.93	159.93	\N	5
2025-11-04 16:46:00+00	BNB	1 minute	936.95	936.95	936.95	936.95	\N	5
2025-11-04 16:46:00+00	BTC	1 minute	102684	102684	102684	102684	\N	5
2025-11-04 16:46:00+00	ETH	1 minute	3460.93	3460.93	3460.93	3460.93	\N	5
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102657	102657	\N	6
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	935.98	935.98	\N	6
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3458.92	3458.92	\N	6
2025-11-04 16:47:00+00	ETH	1 minute	3458.92	3458.92	3458.92	3458.92	\N	1
2025-11-04 16:47:00+00	BNB	1 minute	935.98	935.98	935.98	935.98	\N	1
2025-11-04 16:47:00+00	SOL	1 minute	159.78	159.78	159.78	159.78	\N	1
2025-11-04 16:47:00+00	BTC	1 minute	102657	102657	102657	102657	\N	1
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102657	\N	65
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	935.98	935.98	\N	65
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3458.92	3458.92	\N	65
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102657	102657	\N	8
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	935.98	935.98	\N	8
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3458.92	3458.92	\N	8
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.78	159.78	\N	8
2025-11-04 16:47:00+00	ETH	1 minute	3458.92	3458.92	3458.92	3458.92	\N	5
2025-11-04 16:47:00+00	BNB	1 minute	935.98	935.98	935.98	935.98	\N	5
2025-11-04 16:47:00+00	SOL	1 minute	159.78	159.78	159.78	159.78	\N	5
2025-11-04 16:47:00+00	BTC	1 minute	102657	102657	102657	102657	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.78	159.78	\N	69
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102649	102657	\N	69
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	935.98	935.98	\N	69
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3458.92	3458.92	\N	69
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102657	102657	\N	10
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	935.98	935.98	\N	10
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3458.92	3458.92	\N	10
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.78	159.78	\N	10
2025-11-04 16:47:00+00	ETH	1 minute	3458.92	3458.92	3458.92	3458.92	\N	5
2025-11-04 16:47:00+00	BNB	1 minute	935.98	935.98	935.98	935.98	\N	5
2025-11-04 16:47:00+00	SOL	1 minute	159.78	159.78	159.78	159.78	\N	5
2025-11-04 16:47:00+00	BTC	1 minute	102657	102657	102657	102657	\N	5
2025-11-04 16:49:00+00	BTC	1 minute	102608	102608	102608	102608	\N	1
2025-11-04 16:49:00+00	ETH	1 minute	3454.46	3454.46	3454.46	3454.46	\N	1
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102608	102608	\N	70
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3454.46	3454.46	\N	70
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102608	102608	\N	12
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	934.65	934.65	\N	12
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3454.46	3454.46	\N	12
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.48	159.48	\N	12
2025-11-04 16:49:00+00	BNB	1 minute	934.65	934.65	934.65	934.65	\N	4
2025-11-04 16:49:00+00	BTC	1 minute	102608	102608	102608	102608	\N	4
2025-11-04 16:49:00+00	ETH	1 minute	3454.46	3454.46	3454.46	3454.46	\N	4
2025-11-04 16:49:00+00	SOL	1 minute	159.48	159.48	159.48	159.48	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.48	159.48	\N	74
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102608	102608	\N	74
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	934.65	934.65	\N	74
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3454.46	3454.46	\N	74
2025-11-04 16:45:00+00	BTC	5 minutes	102684	102684	102608	102608	\N	15
2025-11-04 16:45:00+00	BNB	5 minutes	936.95	936.95	934.65	934.65	\N	15
2025-11-04 16:45:00+00	ETH	5 minutes	3460.93	3460.93	3454.46	3454.46	\N	15
2025-11-04 16:45:00+00	SOL	5 minutes	159.93	159.93	159.48	159.48	\N	15
2025-11-04 16:49:00+00	BNB	1 minute	934.65	934.65	934.65	934.65	\N	5
2025-11-04 16:49:00+00	BTC	1 minute	102608	102608	102608	102608	\N	5
2025-11-04 16:49:00+00	ETH	1 minute	3454.46	3454.46	3454.46	3454.46	\N	5
2025-11-04 16:49:00+00	SOL	1 minute	159.48	159.48	159.48	159.48	\N	5
2025-11-04 16:49:00+00	BNB	1 minute	934.65	934.65	934.65	934.65	\N	5
2025-11-04 16:49:00+00	BTC	1 minute	102608	102608	102608	102608	\N	5
2025-11-04 16:49:00+00	ETH	1 minute	3454.46	3454.46	3454.46	3454.46	\N	5
2025-11-04 16:49:00+00	SOL	1 minute	159.48	159.48	159.48	159.48	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.1	159.1	\N	75
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102560	102560	\N	75
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	932.52	932.52	\N	75
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3452.5	3452.5	\N	75
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	932.52	932.52	\N	1
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3452.5	3452.5	\N	1
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102560	102560	\N	1
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	159.1	159.1	\N	1
2025-11-04 16:50:00+00	BTC	1 minute	102560	102560	102560	102560	\N	2
2025-11-04 16:50:00+00	BNB	1 minute	932.52	932.52	932.52	932.52	\N	2
2025-11-04 16:50:00+00	ETH	1 minute	3452.5	3452.5	3452.5	3452.5	\N	2
2025-11-04 16:50:00+00	SOL	1 minute	159.1	159.1	159.1	159.1	\N	2
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.1	159.1	\N	78
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102560	102560	\N	78
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	932.52	932.52	\N	78
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3452.5	3452.5	\N	78
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	932.52	932.52	\N	5
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3452.5	3452.5	\N	5
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102560	102560	\N	5
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	159.1	159.1	\N	5
2025-11-04 16:50:00+00	BTC	1 minute	102560	102560	102560	102560	\N	5
2025-11-04 16:50:00+00	BNB	1 minute	932.52	932.52	932.52	932.52	\N	5
2025-11-04 16:50:00+00	ETH	1 minute	3452.5	3452.5	3452.5	3452.5	\N	5
2025-11-04 16:50:00+00	SOL	1 minute	159.1	159.1	159.1	159.1	\N	5
2025-11-04 16:50:00+00	BTC	1 minute	102560	102560	102560	102560	\N	5
2025-11-04 16:50:00+00	BNB	1 minute	932.52	932.52	932.52	932.52	\N	5
2025-11-04 16:50:00+00	ETH	1 minute	3452.5	3452.5	3452.5	3452.5	\N	5
2025-11-04 16:50:00+00	SOL	1 minute	159.1	159.1	159.1	159.1	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	159.1	159.1	\N	79
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102560	102560	\N	79
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	932.52	932.52	\N	79
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3452.5	3452.5	\N	79
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	930.57	930.57	\N	6
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3444.38	3444.38	\N	6
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102472	102472	\N	6
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	158.92	158.92	\N	6
2025-11-04 16:52:00+00	BTC	1 minute	102472	102472	102472	102472	\N	1
2025-11-04 16:52:00+00	ETH	1 minute	3444.38	3444.38	3444.38	3444.38	\N	1
2025-11-04 16:52:00+00	BNB	1 minute	930.57	930.57	930.57	930.57	\N	1
2025-11-04 16:52:00+00	SOL	1 minute	158.92	158.92	158.92	158.92	\N	1
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.92	158.92	\N	80
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102472	102472	\N	80
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	930.57	930.57	\N	80
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3444.38	3444.38	\N	80
2025-11-04 16:52:00+00	BTC	1 minute	102472	102472	102472	102472	\N	4
2025-11-04 16:52:00+00	ETH	1 minute	3444.38	3444.38	3444.38	3444.38	\N	4
2025-11-04 16:52:00+00	BNB	1 minute	930.57	930.57	930.57	930.57	\N	4
2025-11-04 16:52:00+00	SOL	1 minute	158.92	158.92	158.92	158.92	\N	4
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	930.57	930.57	\N	10
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3444.38	3444.38	\N	10
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102472	102472	\N	10
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	158.92	158.92	\N	10
2025-11-04 16:52:00+00	BTC	1 minute	102472	102472	102472	102472	\N	5
2025-11-04 16:52:00+00	ETH	1 minute	3444.38	3444.38	3444.38	3444.38	\N	5
2025-11-04 16:52:00+00	BNB	1 minute	930.57	930.57	930.57	930.57	\N	5
2025-11-04 16:52:00+00	SOL	1 minute	158.92	158.92	158.92	158.92	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.92	158.92	\N	84
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102472	102472	\N	84
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	930.57	930.57	\N	84
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3444.38	3444.38	\N	84
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.59	158.59	\N	85
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102301	\N	85
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	929.53	\N	85
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3433.49	\N	85
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	929.53	929.53	\N	11
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3433.49	3433.49	\N	11
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102301	102301	\N	11
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	158.59	158.59	\N	11
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	\N	1
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	\N	1
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	\N	1
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	\N	1
2025-11-04 16:52:00+00	BTC	1 minute	102472	102472	102472	102472	\N	5
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	\N	1
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	\N	1
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	\N	1
2025-11-04 16:52:00+00	ETH	1 minute	3444.38	3444.38	3444.38	3444.38	\N	5
2025-11-04 16:52:00+00	BNB	1 minute	930.57	930.57	930.57	930.57	\N	5
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	\N	1
2025-11-04 16:52:00+00	SOL	1 minute	158.92	158.92	158.92	158.92	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.59	158.59	\N	86
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102301	\N	86
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	929.53	\N	86
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3433.49	\N	86
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	929.53	929.53	\N	13
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3433.49	3433.49	\N	13
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102301	102301	\N	13
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	158.59	158.59	\N	13
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	\N	4
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	\N	4
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	\N	4
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.59	158.59	\N	89
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102301	\N	89
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	929.53	\N	89
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3433.49	\N	89
2025-11-04 16:50:00+00	BNB	5 minutes	932.52	932.52	929.53	929.53	\N	15
2025-11-04 16:50:00+00	ETH	5 minutes	3452.5	3452.5	3433.49	3433.49	\N	15
2025-11-04 16:50:00+00	BTC	5 minutes	102560	102560	102301	102301	\N	15
2025-11-04 16:50:00+00	SOL	5 minutes	159.1	159.1	158.59	158.59	\N	15
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	\N	5
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	\N	5
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	\N	5
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	\N	5
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	\N	5
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	\N	5
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	\N	5
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.57	158.57	\N	90
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102337	\N	90
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	930.81	\N	90
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3437.79	\N	90
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	930.81	930.81	930.81	\N	2
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3437.79	3437.79	3437.79	\N	2
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102337	102337	102337	\N	2
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.57	158.57	\N	2
2025-11-04 16:55:00+00	BTC	1 minute	102337	102337	102337	102337	\N	3
2025-11-04 16:55:00+00	ETH	1 minute	3437.79	3437.79	3437.79	3437.79	\N	3
2025-11-04 16:55:00+00	BNB	1 minute	930.81	930.81	930.81	930.81	\N	3
2025-11-04 16:55:00+00	SOL	1 minute	158.57	158.57	158.57	158.57	\N	3
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.57	158.57	\N	94
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102337	\N	94
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	930.81	\N	94
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3437.79	\N	94
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	930.81	930.81	930.81	\N	5
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3437.79	3437.79	3437.79	\N	5
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102337	102337	102337	\N	5
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.57	158.57	\N	5
2025-11-04 16:55:00+00	BTC	1 minute	102337	102337	102337	102337	\N	5
2025-11-04 16:55:00+00	ETH	1 minute	3437.79	3437.79	3437.79	3437.79	\N	5
2025-11-04 16:55:00+00	BNB	1 minute	930.81	930.81	930.81	930.81	\N	5
2025-11-04 16:55:00+00	SOL	1 minute	158.57	158.57	158.57	158.57	\N	5
2025-11-04 16:55:00+00	BTC	1 minute	102337	102337	102337	102337	\N	5
2025-11-04 16:55:00+00	ETH	1 minute	3437.79	3437.79	3437.79	3437.79	\N	5
2025-11-04 16:55:00+00	BNB	1 minute	930.81	930.81	930.81	930.81	\N	5
2025-11-04 16:55:00+00	SOL	1 minute	158.57	158.57	158.57	158.57	\N	5
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.81	931.98	\N	6
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.81	3437.79	3443.81	\N	6
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102337	102422	\N	6
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.55	158.55	\N	6
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.55	158.55	\N	95
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102422	\N	95
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	95
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.81	\N	95
2025-11-04 16:56:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	1
2025-11-04 16:56:00+00	BTC	1 minute	102422	102422	102422	102422	\N	1
2025-11-04 16:56:00+00	SOL	1 minute	158.55	158.55	158.55	158.55	\N	1
2025-11-04 16:56:00+00	ETH	1 minute	3443.81	3443.81	3443.81	3443.81	\N	1
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.81	931.98	\N	7
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.81	3437.79	3443.81	\N	7
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102337	102422	\N	7
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.55	158.55	\N	7
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.55	158.55	\N	97
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102422	\N	97
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	97
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.81	\N	97
2025-11-04 16:56:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	4
2025-11-04 16:56:00+00	BTC	1 minute	102422	102422	102422	102422	\N	4
2025-11-04 16:56:00+00	SOL	1 minute	158.55	158.55	158.55	158.55	\N	4
2025-11-04 16:56:00+00	ETH	1 minute	3443.81	3443.81	3443.81	3443.81	\N	4
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.81	931.98	\N	10
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.81	3437.79	3443.81	\N	10
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102337	102422	\N	10
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.55	158.55	\N	10
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.55	158.55	\N	99
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102422	\N	99
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	99
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.81	\N	99
2025-11-04 16:56:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	5
2025-11-04 16:56:00+00	BTC	1 minute	102422	102422	102422	102422	\N	5
2025-11-04 16:56:00+00	SOL	1 minute	158.55	158.55	158.55	158.55	\N	5
2025-11-04 16:56:00+00	ETH	1 minute	3443.81	3443.81	3443.81	3443.81	\N	5
2025-11-04 16:56:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	5
2025-11-04 16:56:00+00	BTC	1 minute	102422	102422	102422	102422	\N	5
2025-11-04 16:56:00+00	SOL	1 minute	158.55	158.55	158.55	158.55	\N	5
2025-11-04 16:56:00+00	ETH	1 minute	3443.81	3443.81	3443.81	3443.81	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.53	158.53	\N	100
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102411	\N	100
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	100
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.92	\N	100
2025-11-04 16:58:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	1
2025-11-04 16:58:00+00	ETH	1 minute	3443.92	3443.92	3443.92	3443.92	\N	1
2025-11-04 16:58:00+00	BTC	1 minute	102411	102411	102411	102411	\N	1
2025-11-04 16:58:00+00	SOL	1 minute	158.53	158.53	158.53	158.53	\N	1
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.81	931.98	\N	11
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.92	3437.79	3443.92	\N	11
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102337	102411	\N	11
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.53	158.53	\N	11
2025-11-04 16:58:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	3
2025-11-04 16:58:00+00	ETH	1 minute	3443.92	3443.92	3443.92	3443.92	\N	3
2025-11-04 16:58:00+00	BTC	1 minute	102411	102411	102411	102411	\N	3
2025-11-04 16:58:00+00	SOL	1 minute	158.53	158.53	158.53	158.53	\N	3
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.53	158.53	\N	103
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102411	\N	103
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	103
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.92	\N	103
2025-11-04 16:58:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	5
2025-11-04 16:58:00+00	ETH	1 minute	3443.92	3443.92	3443.92	3443.92	\N	5
2025-11-04 16:58:00+00	BTC	1 minute	102411	102411	102411	102411	\N	5
2025-11-04 16:58:00+00	SOL	1 minute	158.53	158.53	158.53	158.53	\N	5
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.81	931.98	\N	15
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.92	3437.79	3443.92	\N	15
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102337	102411	\N	15
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.53	158.53	\N	15
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.53	158.53	\N	104
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102301	102411	\N	104
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	931.98	\N	104
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.49	3443.92	\N	104
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.2	930.2	\N	16
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.92	3433.15	3433.15	\N	16
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102277	102277	\N	16
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.47	158.47	\N	16
2025-11-04 16:59:00+00	BTC	1 minute	102277	102277	102277	102277	\N	1
2025-11-04 16:59:00+00	BNB	1 minute	930.2	930.2	930.2	930.2	\N	1
2025-11-04 16:59:00+00	ETH	1 minute	3433.15	3433.15	3433.15	3433.15	\N	1
2025-11-04 16:59:00+00	SOL	1 minute	158.47	158.47	158.47	158.47	\N	1
2025-11-04 16:58:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	\N	5
2025-11-04 16:58:00+00	ETH	1 minute	3443.92	3443.92	3443.92	3443.92	\N	5
2025-11-04 16:58:00+00	BTC	1 minute	102411	102411	102411	102411	\N	5
2025-11-04 16:59:00+00	BTC	1 minute	102277	102277	102277	102277	\N	2
2025-11-04 16:59:00+00	BNB	1 minute	930.2	930.2	930.2	930.2	\N	2
2025-11-04 16:59:00+00	ETH	1 minute	3433.15	3433.15	3433.15	3433.15	\N	2
2025-11-04 16:59:00+00	SOL	1 minute	158.47	158.47	158.47	158.47	\N	2
2025-11-04 16:58:00+00	SOL	1 minute	158.53	158.53	158.53	158.53	\N	5
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.47	158.47	\N	107
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102277	102277	\N	107
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	930.2	\N	107
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.15	3433.15	\N	107
2025-11-04 16:55:00+00	BNB	5 minutes	930.81	931.98	930.2	930.2	\N	19
2025-11-04 16:55:00+00	ETH	5 minutes	3437.79	3443.92	3433.15	3433.15	\N	19
2025-11-04 16:55:00+00	BTC	5 minutes	102337	102422	102277	102277	\N	19
2025-11-04 16:55:00+00	SOL	5 minutes	158.57	158.57	158.47	158.47	\N	19
2025-11-04 16:59:00+00	BTC	1 minute	102277	102277	102277	102277	\N	4
2025-11-04 16:59:00+00	BNB	1 minute	930.2	930.2	930.2	930.2	\N	4
2025-11-04 16:59:00+00	ETH	1 minute	3433.15	3433.15	3433.15	3433.15	\N	4
2025-11-04 16:59:00+00	SOL	1 minute	158.47	158.47	158.47	158.47	\N	4
2025-11-04 16:00:00+00	SOL	1 hour	160.4	160.67	158.47	158.47	\N	108
2025-11-04 16:00:00+00	BTC	1 hour	102699	102831	102277	102277	\N	108
2025-11-04 16:00:00+00	BNB	1 hour	942.23	944.31	929.53	930.2	\N	108
2025-11-04 16:00:00+00	ETH	1 hour	3473.05	3481.47	3433.15	3433.15	\N	108
2025-11-04 17:00:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	1
2025-11-04 17:00:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	1
2025-11-04 17:00:00+00	BTC	1 minute	102187	102187	102187	102187	\N	1
2025-11-04 17:00:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	1
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3428.85	3428.85	\N	1
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	929.67	929.67	\N	1
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102187	102187	\N	1
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	158.37	158.37	\N	1
2025-11-04 17:00:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	1
2025-11-04 16:59:00+00	BTC	1 minute	102277	102277	102277	102277	\N	4
2025-11-04 16:59:00+00	BNB	1 minute	930.2	930.2	930.2	930.2	\N	4
2025-11-04 17:00:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	1
2025-11-04 16:59:00+00	ETH	1 minute	3433.15	3433.15	3433.15	3433.15	\N	4
2025-11-04 16:59:00+00	SOL	1 minute	158.47	158.47	158.47	158.47	\N	4
2025-11-04 17:00:00+00	BTC	1 minute	102187	102187	102187	102187	\N	1
2025-11-04 17:00:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102187	102187	\N	2
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3428.85	3428.85	\N	2
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	158.37	158.37	\N	2
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	929.67	929.67	\N	2
2025-11-04 17:01:00+00	BTC	1 minute	102187	102187	102187	102187	\N	1
2025-11-04 17:00:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	2
2025-11-04 17:01:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	1
2025-11-04 17:00:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	2
2025-11-04 17:01:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	1
2025-11-04 17:00:00+00	BTC	1 minute	102187	102187	102187	102187	\N	2
2025-11-04 17:00:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	2
2025-11-04 17:01:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	1
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3428.85	3428.85	\N	4
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	929.67	929.67	\N	4
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102187	102187	\N	4
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	158.37	158.37	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102187	102187	\N	6
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3428.85	3428.85	\N	6
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	158.37	158.37	\N	6
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	929.67	929.67	\N	6
2025-11-04 17:01:00+00	BTC	1 minute	102187	102187	102187	102187	\N	4
2025-11-04 17:01:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	4
2025-11-04 17:01:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	4
2025-11-04 17:01:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	4
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3428.85	3428.85	\N	6
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	929.67	929.67	\N	6
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102187	102187	\N	6
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	158.37	158.37	\N	6
2025-11-04 17:01:00+00	BTC	1 minute	102187	102187	102187	102187	\N	4
2025-11-04 17:00:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	2
2025-11-04 17:01:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	\N	4
2025-11-04 17:00:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	2
2025-11-04 17:01:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	4
2025-11-04 17:00:00+00	BTC	1 minute	102187	102187	102187	102187	\N	2
2025-11-04 17:00:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	\N	2
2025-11-04 17:01:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102128	102128	\N	7
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3422.02	3422.02	\N	7
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	158.18	158.18	\N	7
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	928.23	928.23	\N	7
2025-11-04 17:02:00+00	BNB	1 minute	928.23	928.23	928.23	928.23	\N	1
2025-11-04 17:02:00+00	SOL	1 minute	158.18	158.18	158.18	158.18	\N	1
2025-11-04 17:02:00+00	ETH	1 minute	3422.02	3422.02	3422.02	3422.02	\N	1
2025-11-04 17:02:00+00	BTC	1 minute	102128	102128	102128	102128	\N	1
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3422.02	3422.02	\N	7
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	928.23	928.23	\N	7
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102128	102128	\N	7
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	158.18	158.18	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102128	102128	\N	9
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3422.02	3422.02	\N	9
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	158.18	158.18	\N	9
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	928.23	928.23	\N	9
2025-11-04 17:02:00+00	BNB	1 minute	928.23	928.23	928.23	928.23	\N	4
2025-11-04 17:02:00+00	SOL	1 minute	158.18	158.18	158.18	158.18	\N	4
2025-11-04 17:02:00+00	ETH	1 minute	3422.02	3422.02	3422.02	3422.02	\N	4
2025-11-04 17:02:00+00	BTC	1 minute	102128	102128	102128	102128	\N	4
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3422.02	3422.02	\N	10
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	928.23	928.23	\N	10
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102128	102128	\N	10
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	158.18	158.18	\N	10
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102128	102128	\N	10
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3422.02	3422.02	\N	10
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	158.18	158.18	\N	10
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	928.23	928.23	\N	10
2025-11-04 17:02:00+00	BNB	1 minute	928.23	928.23	928.23	928.23	\N	4
2025-11-04 17:02:00+00	SOL	1 minute	158.18	158.18	158.18	158.18	\N	4
2025-11-04 17:02:00+00	ETH	1 minute	3422.02	3422.02	3422.02	3422.02	\N	4
2025-11-04 17:02:00+00	BTC	1 minute	102128	102128	102128	102128	\N	4
2025-11-04 17:03:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	\N	1
2025-11-04 17:03:00+00	BTC	1 minute	102019	102019	102019	102019	\N	1
2025-11-04 17:03:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	\N	1
2025-11-04 17:03:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	\N	1
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3420.99	3420.99	\N	11
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	927.31	927.31	\N	11
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102019	102019	\N	11
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	157.94	157.94	\N	11
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102019	102019	\N	11
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3420.99	3420.99	\N	11
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.94	157.94	\N	11
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	927.31	927.31	\N	11
2025-11-04 17:03:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	\N	3
2025-11-04 17:03:00+00	BTC	1 minute	102019	102019	102019	102019	\N	3
2025-11-04 17:03:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	\N	3
2025-11-04 17:03:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	\N	3
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3420.99	3420.99	\N	15
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	927.31	927.31	\N	15
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102019	102019	\N	15
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	157.94	157.94	\N	15
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	102019	102019	\N	16
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3420.99	3420.99	\N	16
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.94	157.94	\N	16
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	927.31	927.31	\N	16
2025-11-04 17:03:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	\N	3
2025-11-04 17:03:00+00	BTC	1 minute	102019	102019	102019	102019	\N	3
2025-11-04 17:03:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	\N	3
2025-11-04 17:04:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	\N	3
2025-11-04 17:04:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	\N	3
2025-11-04 17:04:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	\N	3
2025-11-04 17:03:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	\N	3
2025-11-04 17:04:00+00	BTC	1 minute	102019	102019	102019	102019	\N	3
2025-11-04 17:04:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	\N	3
2025-11-04 17:04:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	\N	3
2025-11-04 17:04:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	\N	3
2025-11-04 17:04:00+00	BTC	1 minute	102019	102019	102019	102019	\N	3
2025-11-04 17:00:00+00	ETH	5 minutes	3428.85	3428.85	3420.99	3420.99	\N	16
2025-11-04 17:00:00+00	BNB	5 minutes	929.67	929.67	927.31	927.31	\N	16
2025-11-04 17:00:00+00	BTC	5 minutes	102187	102187	102019	102019	\N	16
2025-11-04 17:00:00+00	SOL	5 minutes	158.37	158.37	157.94	157.94	\N	16
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101931	101931	\N	17
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3418.86	3418.86	\N	17
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.76	157.76	\N	17
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	924.76	924.76	\N	17
2025-11-04 17:05:00+00	BNB	1 minute	924.76	924.76	924.76	924.76	\N	1
2025-11-04 17:05:00+00	ETH	1 minute	3418.86	3418.86	3418.86	3418.86	\N	1
2025-11-04 17:05:00+00	SOL	1 minute	157.76	157.76	157.76	157.76	\N	1
2025-11-04 17:05:00+00	BTC	1 minute	101931	101931	101931	101931	\N	1
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101931	101931	\N	2
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3418.86	3418.86	\N	2
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	924.76	924.76	\N	2
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	157.76	157.76	\N	2
2025-11-04 17:05:00+00	BNB	1 minute	924.76	924.76	924.76	924.76	\N	4
2025-11-04 17:05:00+00	ETH	1 minute	3418.86	3418.86	3418.86	3418.86	\N	4
2025-11-04 17:05:00+00	SOL	1 minute	157.76	157.76	157.76	157.76	\N	4
2025-11-04 17:05:00+00	BTC	1 minute	101931	101931	101931	101931	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101931	101931	\N	20
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3418.86	3418.86	\N	20
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.76	157.76	\N	20
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	924.76	924.76	\N	20
2025-11-04 17:05:00+00	BNB	1 minute	924.76	924.76	924.76	924.76	\N	4
2025-11-04 17:05:00+00	ETH	1 minute	3418.86	3418.86	3418.86	3418.86	\N	4
2025-11-04 17:05:00+00	SOL	1 minute	157.76	157.76	157.76	157.76	\N	4
2025-11-04 17:05:00+00	BTC	1 minute	101931	101931	101931	101931	\N	4
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101931	101931	\N	4
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3418.86	3418.86	\N	4
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	924.76	924.76	\N	4
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	157.76	157.76	\N	4
2025-11-04 17:06:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	1
2025-11-04 17:06:00+00	BTC	1 minute	101761	101761	101761	101761	\N	1
2025-11-04 17:06:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	1
2025-11-04 17:06:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101761	\N	21
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3408.45	3408.45	\N	21
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.35	157.35	\N	21
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	921.44	\N	21
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101761	\N	5
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3408.45	3408.45	\N	5
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	921.44	\N	5
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	157.35	157.35	\N	5
2025-11-04 17:06:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	3
2025-11-04 17:06:00+00	BTC	1 minute	101761	101761	101761	101761	\N	3
2025-11-04 17:06:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	3
2025-11-04 17:07:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	1
2025-11-04 17:06:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	3
2025-11-04 17:07:00+00	BTC	1 minute	101761	101761	101761	101761	\N	1
2025-11-04 17:07:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	1
2025-11-04 17:07:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	1
2025-11-04 17:06:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	3
2025-11-04 17:06:00+00	BTC	1 minute	101761	101761	101761	101761	\N	3
2025-11-04 17:06:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	3
2025-11-04 17:07:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	2
2025-11-04 17:06:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	3
2025-11-04 17:07:00+00	BTC	1 minute	101761	101761	101761	101761	\N	2
2025-11-04 17:07:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	2
2025-11-04 17:07:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	2
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101761	\N	26
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3408.45	3408.45	\N	26
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	157.35	157.35	\N	26
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	921.44	\N	26
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101761	\N	10
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3408.45	3408.45	\N	10
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	921.44	\N	10
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	157.35	157.35	\N	10
2025-11-04 17:07:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	3
2025-11-04 17:07:00+00	BTC	1 minute	101761	101761	101761	101761	\N	3
2025-11-04 17:07:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	3
2025-11-04 17:07:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	3
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101789	\N	11
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3408.45	3409.94	\N	11
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	922.38	\N	11
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	156.92	156.92	\N	11
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101789	\N	27
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3408.45	3409.94	\N	27
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.92	156.92	\N	27
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	922.38	\N	27
2025-11-04 17:08:00+00	BNB	1 minute	922.38	922.38	922.38	922.38	\N	1
2025-11-04 17:08:00+00	BTC	1 minute	101789	101789	101789	101789	\N	1
2025-11-04 17:08:00+00	ETH	1 minute	3409.94	3409.94	3409.94	3409.94	\N	1
2025-11-04 17:07:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	\N	3
2025-11-04 17:07:00+00	BTC	1 minute	101761	101761	101761	101761	\N	3
2025-11-04 17:07:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	\N	3
2025-11-04 17:07:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	\N	3
2025-11-04 17:08:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	1
2025-11-04 17:08:00+00	BNB	1 minute	922.38	922.38	922.38	922.38	\N	2
2025-11-04 17:08:00+00	BTC	1 minute	101789	101789	101789	101789	\N	2
2025-11-04 17:08:00+00	ETH	1 minute	3409.94	3409.94	3409.94	3409.94	\N	2
2025-11-04 17:08:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	2
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101789	\N	13
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3408.45	3409.94	\N	13
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	922.38	\N	13
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	156.92	156.92	\N	13
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101789	\N	30
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3408.45	3409.94	\N	30
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.92	156.92	\N	30
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	922.38	\N	30
2025-11-04 17:08:00+00	BNB	1 minute	922.38	922.38	922.38	922.38	\N	4
2025-11-04 17:08:00+00	BTC	1 minute	101789	101789	101789	101789	\N	4
2025-11-04 17:08:00+00	ETH	1 minute	3409.94	3409.94	3409.94	3409.94	\N	4
2025-11-04 17:08:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	4
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101789	\N	14
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3408.45	3409.94	\N	14
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	922.38	\N	14
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	156.92	156.92	\N	14
2025-11-04 17:08:00+00	BNB	1 minute	922.38	922.38	922.38	922.38	\N	4
2025-11-04 17:08:00+00	BTC	1 minute	101789	101789	101789	101789	\N	4
2025-11-04 17:08:00+00	ETH	1 minute	3409.94	3409.94	3409.94	3409.94	\N	4
2025-11-04 17:08:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101770	\N	31
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3405.42	3405.42	\N	31
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.48	156.48	\N	31
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	922.3	\N	31
2025-11-04 17:09:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	\N	1
2025-11-04 17:09:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	\N	1
2025-11-04 17:09:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	\N	1
2025-11-04 17:09:00+00	BTC	1 minute	101770	101770	101770	101770	\N	1
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101770	\N	16
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3405.42	3405.42	\N	16
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	922.3	\N	16
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	156.48	156.48	\N	16
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101770	\N	34
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3405.42	3405.42	\N	34
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.48	156.48	\N	34
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	922.3	\N	34
2025-11-04 17:09:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	\N	4
2025-11-04 17:09:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	\N	4
2025-11-04 17:09:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	\N	4
2025-11-04 17:10:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	\N	2
2025-11-04 17:10:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	\N	2
2025-11-04 17:10:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	\N	2
2025-11-04 17:09:00+00	BTC	1 minute	101770	101770	101770	101770	\N	4
2025-11-04 17:10:00+00	BTC	1 minute	101770	101770	101770	101770	\N	2
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3405.42	3405.42	\N	2
2025-11-04 17:05:00+00	BTC	5 minutes	101931	101931	101761	101770	\N	18
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	922.3	922.3	\N	2
2025-11-04 17:05:00+00	ETH	5 minutes	3418.86	3418.86	3405.42	3405.42	\N	18
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	156.48	156.48	\N	2
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101770	101770	\N	2
2025-11-04 17:05:00+00	BNB	5 minutes	924.76	924.76	921.44	922.3	\N	18
2025-11-04 17:05:00+00	SOL	5 minutes	157.76	157.76	156.48	156.48	\N	18
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101761	101770	\N	36
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3405.42	3405.42	\N	36
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.48	156.48	\N	36
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	922.3	\N	36
2025-11-04 17:09:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	\N	4
2025-11-04 17:09:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	\N	4
2025-11-04 17:09:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	\N	4
2025-11-04 17:10:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	\N	2
2025-11-04 17:10:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	\N	2
2025-11-04 17:10:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	\N	2
2025-11-04 17:09:00+00	BTC	1 minute	101770	101770	101770	101770	\N	4
2025-11-04 17:10:00+00	BTC	1 minute	101770	101770	101770	101770	\N	2
2025-11-04 17:11:00+00	ETH	1 minute	3398.3	3398.3	3398.3	3398.3	\N	1
2025-11-04 17:11:00+00	BTC	1 minute	101604	101604	101604	101604	\N	1
2025-11-04 17:11:00+00	SOL	1 minute	156.25	156.25	156.25	156.25	\N	1
2025-11-04 17:11:00+00	BNB	1 minute	921.84	921.84	921.84	921.84	\N	1
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3398.3	3398.3	\N	3
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	921.84	921.84	\N	3
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	156.25	156.25	\N	3
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101604	101604	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101604	101604	\N	38
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3398.3	3398.3	\N	38
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.25	156.25	\N	38
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	921.84	\N	38
2025-11-04 17:11:00+00	ETH	1 minute	3398.3	3398.3	3398.3	3398.3	\N	4
2025-11-04 17:11:00+00	BTC	1 minute	101604	101604	101604	101604	\N	4
2025-11-04 17:11:00+00	SOL	1 minute	156.25	156.25	156.25	156.25	\N	4
2025-11-04 17:11:00+00	BNB	1 minute	921.84	921.84	921.84	921.84	\N	4
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3398.3	3398.3	\N	7
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	921.84	921.84	\N	7
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	156.25	156.25	\N	7
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101604	101604	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101604	101604	\N	41
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3398.3	3398.3	\N	41
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	156.25	156.25	\N	41
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	921.44	921.84	\N	41
2025-11-04 17:11:00+00	ETH	1 minute	3398.3	3398.3	3398.3	3398.3	\N	5
2025-11-04 17:11:00+00	BTC	1 minute	101604	101604	101604	101604	\N	5
2025-11-04 17:11:00+00	SOL	1 minute	156.25	156.25	156.25	156.25	\N	5
2025-11-04 17:11:00+00	BNB	1 minute	921.84	921.84	921.84	921.84	\N	5
2025-11-04 17:11:00+00	ETH	1 minute	3398.3	3398.3	3398.3	3398.3	\N	5
2025-11-04 17:11:00+00	BTC	1 minute	101604	101604	101604	101604	\N	5
2025-11-04 17:11:00+00	SOL	1 minute	156.25	156.25	156.25	156.25	\N	5
2025-11-04 17:11:00+00	BNB	1 minute	921.84	921.84	921.84	921.84	\N	5
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3389.34	3389.34	\N	8
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	916.58	916.58	\N	8
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	155.56	155.56	\N	8
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101332	101332	\N	8
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101332	101332	\N	43
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3389.34	3389.34	\N	43
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.56	155.56	\N	43
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	916.58	916.58	\N	43
2025-11-04 17:12:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	\N	3
2025-11-04 17:12:00+00	BTC	1 minute	101332	101332	101332	101332	\N	3
2025-11-04 17:12:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	\N	3
2025-11-04 17:12:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	\N	3
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3389.34	3389.34	\N	12
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	916.58	916.58	\N	12
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	155.56	155.56	\N	12
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101332	101332	\N	12
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101332	101332	\N	47
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3389.34	3389.34	\N	47
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.56	155.56	\N	47
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	916.58	916.58	\N	47
2025-11-04 17:12:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	\N	4
2025-11-04 17:13:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	\N	2
2025-11-04 17:12:00+00	BTC	1 minute	101332	101332	101332	101332	\N	4
2025-11-04 17:13:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	\N	2
2025-11-04 17:12:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	\N	4
2025-11-04 17:13:00+00	BTC	1 minute	101332	101332	101332	101332	\N	2
2025-11-04 17:13:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	\N	2
2025-11-04 17:12:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	\N	4
2025-11-04 17:12:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	\N	4
2025-11-04 17:13:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	\N	2
2025-11-04 17:12:00+00	BTC	1 minute	101332	101332	101332	101332	\N	4
2025-11-04 17:13:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	\N	2
2025-11-04 17:12:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	\N	4
2025-11-04 17:13:00+00	BTC	1 minute	101332	101332	101332	101332	\N	2
2025-11-04 17:13:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	\N	2
2025-11-04 17:12:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	\N	4
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3389.34	3389.34	\N	13
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	916.58	916.58	\N	13
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	155.56	155.56	\N	13
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101332	101332	\N	13
2025-11-04 17:14:00+00	ETH	1 minute	3387.11	3387.11	3387.11	3387.11	\N	1
2025-11-04 17:14:00+00	BNB	1 minute	915.67	915.67	915.67	915.67	\N	1
2025-11-04 17:14:00+00	SOL	1 minute	155.24	155.24	155.24	155.24	\N	1
2025-11-04 17:14:00+00	BTC	1 minute	101300	101300	101300	101300	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101300	101300	\N	48
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3387.11	3387.11	\N	48
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.24	155.24	\N	48
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	915.67	\N	48
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3387.11	3387.11	\N	14
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	915.67	915.67	\N	14
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	155.24	155.24	\N	14
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101300	101300	\N	14
2025-11-04 17:14:00+00	ETH	1 minute	3387.11	3387.11	3387.11	3387.11	\N	4
2025-11-04 17:14:00+00	BNB	1 minute	915.67	915.67	915.67	915.67	\N	4
2025-11-04 17:14:00+00	SOL	1 minute	155.24	155.24	155.24	155.24	\N	4
2025-11-04 17:14:00+00	BTC	1 minute	101300	101300	101300	101300	\N	4
2025-11-04 17:14:00+00	ETH	1 minute	3387.11	3387.11	3387.11	3387.11	\N	5
2025-11-04 17:14:00+00	BNB	1 minute	915.67	915.67	915.67	915.67	\N	5
2025-11-04 17:14:00+00	SOL	1 minute	155.24	155.24	155.24	155.24	\N	5
2025-11-04 17:14:00+00	BTC	1 minute	101300	101300	101300	101300	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101300	101300	\N	52
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3387.11	3387.11	\N	52
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.24	155.24	\N	52
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	915.67	\N	52
2025-11-04 17:10:00+00	ETH	5 minutes	3405.42	3405.42	3387.11	3387.11	\N	18
2025-11-04 17:10:00+00	BNB	5 minutes	922.3	922.3	915.67	915.67	\N	18
2025-11-04 17:10:00+00	SOL	5 minutes	156.48	156.48	155.24	155.24	\N	18
2025-11-04 17:10:00+00	BTC	5 minutes	101770	101770	101300	101300	\N	18
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101300	101331	\N	53
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3387.11	3387.54	\N	53
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.06	155.06	\N	53
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.66	\N	53
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101331	101331	\N	1
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.66	916.66	916.66	\N	1
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3387.54	3387.54	\N	1
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	155.06	155.06	\N	1
2025-11-04 17:15:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	\N	1
2025-11-04 17:15:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	\N	1
2025-11-04 17:15:00+00	BTC	1 minute	101331	101331	101331	101331	\N	1
2025-11-04 17:15:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	\N	1
2025-11-04 17:14:00+00	ETH	1 minute	3387.11	3387.11	3387.11	3387.11	\N	5
2025-11-04 17:14:00+00	BNB	1 minute	915.67	915.67	915.67	915.67	\N	5
2025-11-04 17:14:00+00	SOL	1 minute	155.24	155.24	155.24	155.24	\N	5
2025-11-04 17:15:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	\N	3
2025-11-04 17:15:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	\N	3
2025-11-04 17:15:00+00	BTC	1 minute	101331	101331	101331	101331	\N	3
2025-11-04 17:15:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	\N	3
2025-11-04 17:14:00+00	BTC	1 minute	101300	101300	101300	101300	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101300	101331	\N	56
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3387.11	3387.54	\N	56
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.06	155.06	\N	56
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.66	\N	56
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101331	101331	\N	5
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.66	916.66	916.66	\N	5
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3387.54	3387.54	\N	5
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	155.06	155.06	\N	5
2025-11-04 17:16:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	\N	3
2025-11-04 17:16:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	\N	3
2025-11-04 17:15:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	\N	3
2025-11-04 17:15:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	\N	3
2025-11-04 17:15:00+00	BTC	1 minute	101331	101331	101331	101331	\N	3
2025-11-04 17:16:00+00	BTC	1 minute	101331	101331	101331	101331	\N	3
2025-11-04 17:16:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	\N	3
2025-11-04 17:15:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101300	101331	\N	58
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3387.11	3387.54	\N	58
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	155.06	155.06	\N	58
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.66	\N	58
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101331	101331	\N	6
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.66	916.66	916.66	\N	6
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3387.54	3387.54	\N	6
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	155.06	155.06	\N	6
2025-11-04 17:16:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	\N	3
2025-11-04 17:16:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	\N	3
2025-11-04 17:16:00+00	BTC	1 minute	101331	101331	101331	101331	\N	3
2025-11-04 17:16:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101257	101257	\N	59
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3380.44	3380.44	\N	59
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.32	154.32	\N	59
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.88	\N	59
2025-11-04 17:17:00+00	BNB	1 minute	916.88	916.88	916.88	916.88	\N	1
2025-11-04 17:17:00+00	SOL	1 minute	154.32	154.32	154.32	154.32	\N	1
2025-11-04 17:17:00+00	ETH	1 minute	3380.44	3380.44	3380.44	3380.44	\N	1
2025-11-04 17:17:00+00	BTC	1 minute	101257	101257	101257	101257	\N	1
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101257	101257	\N	7
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.88	916.66	916.88	\N	7
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3380.44	3380.44	\N	7
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	154.32	154.32	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101257	101257	\N	62
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3380.44	3380.44	\N	62
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.32	154.32	\N	62
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.88	\N	62
2025-11-04 17:17:00+00	BNB	1 minute	916.88	916.88	916.88	916.88	\N	5
2025-11-04 17:17:00+00	SOL	1 minute	154.32	154.32	154.32	154.32	\N	5
2025-11-04 17:17:00+00	ETH	1 minute	3380.44	3380.44	3380.44	3380.44	\N	5
2025-11-04 17:17:00+00	BTC	1 minute	101257	101257	101257	101257	\N	5
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101257	101257	\N	11
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.88	916.66	916.88	\N	11
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3380.44	3380.44	\N	11
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	154.32	154.32	\N	11
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101257	101257	\N	63
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3380.44	3380.44	\N	63
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.32	154.32	\N	63
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	915.67	916.88	\N	63
2025-11-04 17:17:00+00	BNB	1 minute	916.88	916.88	916.88	916.88	\N	5
2025-11-04 17:17:00+00	SOL	1 minute	154.32	154.32	154.32	154.32	\N	5
2025-11-04 17:17:00+00	ETH	1 minute	3380.44	3380.44	3380.44	3380.44	\N	5
2025-11-04 17:17:00+00	BTC	1 minute	101257	101257	101257	101257	\N	5
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101078	101078	\N	12
2025-11-04 17:18:00+00	BTC	1 minute	101078	101078	101078	101078	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101078	101078	\N	64
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3373.05	\N	64
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.13	\N	64
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	913.01	\N	64
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101078	101078	\N	15
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.88	913.01	913.01	\N	15
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3373.05	3373.05	\N	15
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	154.13	154.13	\N	15
2025-11-04 17:18:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	\N	2
2025-11-04 17:19:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	\N	3
2025-11-04 17:19:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	\N	3
2025-11-04 17:18:00+00	BTC	1 minute	101078	101078	101078	101078	\N	2
2025-11-04 17:18:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	\N	2
2025-11-04 17:18:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	\N	2
2025-11-04 17:19:00+00	BTC	1 minute	101078	101078	101078	101078	\N	3
2025-11-04 17:19:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101078	101078	\N	69
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3373.05	\N	69
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.13	\N	69
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	913.01	\N	69
2025-11-04 17:18:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	\N	2
2025-11-04 17:19:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	\N	4
2025-11-04 17:19:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	\N	4
2025-11-04 17:18:00+00	BTC	1 minute	101078	101078	101078	101078	\N	2
2025-11-04 17:18:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	\N	2
2025-11-04 17:18:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	\N	2
2025-11-04 17:19:00+00	BTC	1 minute	101078	101078	101078	101078	\N	4
2025-11-04 17:19:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	\N	4
2025-11-04 17:15:00+00	BTC	5 minutes	101331	101331	101078	101078	\N	17
2025-11-04 17:15:00+00	BNB	5 minutes	916.66	916.88	913.01	913.01	\N	17
2025-11-04 17:15:00+00	ETH	5 minutes	3387.54	3387.54	3373.05	3373.05	\N	17
2025-11-04 17:15:00+00	SOL	5 minutes	155.06	155.06	154.13	154.13	\N	17
2025-11-04 17:19:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	\N	4
2025-11-04 17:19:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	\N	4
2025-11-04 17:19:00+00	BTC	1 minute	101078	101078	101078	101078	\N	4
2025-11-04 17:19:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101078	101117	\N	70
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3380.61	\N	70
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.22	\N	70
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	915.23	\N	70
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.22	154.22	154.22	\N	1
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	915.23	915.23	915.23	\N	1
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101117	101117	101117	\N	1
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3380.61	3380.61	3380.61	\N	1
2025-11-04 17:20:00+00	BTC	1 minute	101117	101117	101117	101117	\N	2
2025-11-04 17:20:00+00	BNB	1 minute	915.23	915.23	915.23	915.23	\N	2
2025-11-04 17:20:00+00	ETH	1 minute	3380.61	3380.61	3380.61	3380.61	\N	2
2025-11-04 17:20:00+00	SOL	1 minute	154.22	154.22	154.22	154.22	\N	2
2025-11-04 17:20:00+00	BTC	1 minute	101117	101117	101117	101117	\N	5
2025-11-04 17:20:00+00	BNB	1 minute	915.23	915.23	915.23	915.23	\N	5
2025-11-04 17:20:00+00	ETH	1 minute	3380.61	3380.61	3380.61	3380.61	\N	5
2025-11-04 17:20:00+00	SOL	1 minute	154.22	154.22	154.22	154.22	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101078	101117	\N	74
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3380.61	\N	74
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.22	\N	74
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	915.23	\N	74
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.22	154.22	154.22	\N	5
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	915.23	915.23	915.23	\N	5
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101117	101117	101117	\N	5
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3380.61	3380.61	3380.61	\N	5
2025-11-04 17:20:00+00	BTC	1 minute	101117	101117	101117	101117	\N	5
2025-11-04 17:20:00+00	BNB	1 minute	915.23	915.23	915.23	915.23	\N	5
2025-11-04 17:20:00+00	ETH	1 minute	3380.61	3380.61	3380.61	3380.61	\N	5
2025-11-04 17:20:00+00	SOL	1 minute	154.22	154.22	154.22	154.22	\N	5
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	\N	1
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	\N	1
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	\N	1
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101040	\N	75
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3385.89	\N	75
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.48	\N	75
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	916.13	\N	75
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.48	154.22	154.48	\N	6
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	916.13	915.23	916.13	\N	6
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101117	101040	101040	\N	6
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3385.89	3380.61	3385.89	\N	6
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	\N	2
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	\N	2
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	\N	2
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	\N	2
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	\N	3
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	\N	3
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	\N	3
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101040	\N	78
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3385.89	\N	78
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.48	\N	78
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	916.13	\N	78
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.48	154.22	154.48	\N	10
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	916.13	915.23	916.13	\N	10
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101117	101040	101040	\N	10
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3385.89	3380.61	3385.89	\N	10
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	\N	5
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	\N	5
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	\N	5
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101040	\N	79
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3385.89	\N	79
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.48	\N	79
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	916.13	\N	79
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	\N	5
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	\N	5
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	\N	5
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101293	\N	80
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.9	154.22	154.9	\N	11
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	921.22	915.23	921.22	\N	11
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101293	101040	101293	\N	11
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3395.12	3380.61	3395.12	\N	11
2025-11-04 17:23:00+00	BTC	1 minute	101293	101293	101293	101293	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101293	\N	81
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3395.12	\N	81
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.9	\N	81
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	921.22	\N	81
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.9	154.22	154.9	\N	13
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	921.22	915.23	921.22	\N	13
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101293	101040	101293	\N	13
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3395.12	3380.61	3395.12	\N	13
2025-11-04 17:23:00+00	ETH	1 minute	3395.12	3395.12	3395.12	3395.12	\N	5
2025-11-04 17:23:00+00	BTC	1 minute	101293	101293	101293	101293	\N	5
2025-11-04 17:23:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	\N	5
2025-11-04 17:23:00+00	BNB	1 minute	921.22	921.22	921.22	921.22	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101293	\N	84
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3395.12	\N	84
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	154.9	\N	84
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	921.22	\N	84
2025-11-04 17:20:00+00	SOL	5 minutes	154.22	154.9	154.22	154.9	\N	15
2025-11-04 17:20:00+00	BNB	5 minutes	915.23	921.22	915.23	921.22	\N	15
2025-11-04 17:20:00+00	BTC	5 minutes	101117	101293	101040	101293	\N	15
2025-11-04 17:20:00+00	ETH	5 minutes	3380.61	3395.12	3380.61	3395.12	\N	15
2025-11-04 17:23:00+00	ETH	1 minute	3395.12	3395.12	3395.12	3395.12	\N	5
2025-11-04 17:23:00+00	BTC	1 minute	101293	101293	101293	101293	\N	5
2025-11-04 17:23:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	\N	5
2025-11-04 17:23:00+00	BNB	1 minute	921.22	921.22	921.22	921.22	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101387	\N	85
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3400.21	\N	85
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.42	\N	85
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	925.48	\N	85
2025-11-04 17:25:00+00	SOL	1 minute	155.42	155.42	155.42	155.42	\N	1
2025-11-04 17:25:00+00	BTC	1 minute	101387	101387	101387	101387	\N	1
2025-11-04 17:25:00+00	ETH	1 minute	3400.21	3400.21	3400.21	3400.21	\N	1
2025-11-04 17:25:00+00	BNB	1 minute	925.48	925.48	925.48	925.48	\N	1
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3400.21	3400.21	\N	1
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.42	155.42	155.42	\N	1
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101387	101387	\N	1
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	925.48	925.48	925.48	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101387	\N	87
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3400.21	\N	87
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.42	\N	87
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	925.48	\N	87
2025-11-04 17:25:00+00	SOL	1 minute	155.42	155.42	155.42	155.42	\N	5
2025-11-04 17:25:00+00	BTC	1 minute	101387	101387	101387	101387	\N	5
2025-11-04 17:25:00+00	ETH	1 minute	3400.21	3400.21	3400.21	3400.21	\N	5
2025-11-04 17:25:00+00	BNB	1 minute	925.48	925.48	925.48	925.48	\N	5
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3400.21	3400.21	\N	5
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.42	155.42	155.42	\N	5
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101387	101387	\N	5
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	925.48	925.48	925.48	\N	5
2025-11-04 17:25:00+00	SOL	1 minute	155.42	155.42	155.42	155.42	\N	5
2025-11-04 17:25:00+00	BTC	1 minute	101387	101387	101387	101387	\N	5
2025-11-04 17:25:00+00	ETH	1 minute	3400.21	3400.21	3400.21	3400.21	\N	5
2025-11-04 17:25:00+00	BNB	1 minute	925.48	925.48	925.48	925.48	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101387	\N	89
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3400.21	\N	89
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.42	\N	89
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	925.48	\N	89
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3392.6	3392.6	\N	6
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.75	155.42	155.75	\N	6
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101174	\N	6
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	926.81	925.48	926.81	\N	6
2025-11-04 17:26:00+00	ETH	1 minute	3392.6	3392.6	3392.6	3392.6	\N	1
2025-11-04 17:26:00+00	BTC	1 minute	101174	101174	101174	101174	\N	1
2025-11-04 17:26:00+00	SOL	1 minute	155.75	155.75	155.75	155.75	\N	1
2025-11-04 17:26:00+00	BNB	1 minute	926.81	926.81	926.81	926.81	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101174	\N	91
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3392.6	\N	91
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.75	\N	91
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	926.81	\N	91
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3392.6	3392.6	\N	8
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.75	155.42	155.75	\N	8
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101174	\N	8
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	926.81	925.48	926.81	\N	8
2025-11-04 17:26:00+00	ETH	1 minute	3392.6	3392.6	3392.6	3392.6	\N	4
2025-11-04 17:26:00+00	BTC	1 minute	101174	101174	101174	101174	\N	4
2025-11-04 17:26:00+00	SOL	1 minute	155.75	155.75	155.75	155.75	\N	4
2025-11-04 17:26:00+00	BNB	1 minute	926.81	926.81	926.81	926.81	\N	4
2025-11-04 17:26:00+00	ETH	1 minute	3392.6	3392.6	3392.6	3392.6	\N	5
2025-11-04 17:26:00+00	BTC	1 minute	101174	101174	101174	101174	\N	5
2025-11-04 17:26:00+00	SOL	1 minute	155.75	155.75	155.75	155.75	\N	5
2025-11-04 17:26:00+00	BNB	1 minute	926.81	926.81	926.81	926.81	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101174	\N	94
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3392.6	\N	94
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.75	\N	94
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	926.81	\N	94
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3392.6	3392.6	\N	10
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.75	155.42	155.75	\N	10
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101174	\N	10
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	926.81	925.48	926.81	\N	10
2025-11-04 17:26:00+00	ETH	1 minute	3392.6	3392.6	3392.6	3392.6	\N	5
2025-11-04 17:26:00+00	BTC	1 minute	101174	101174	101174	101174	\N	5
2025-11-04 17:26:00+00	SOL	1 minute	155.75	155.75	155.75	155.75	\N	5
2025-11-04 17:26:00+00	BNB	1 minute	926.81	926.81	926.81	926.81	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101314	\N	95
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3392.61	\N	95
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.99	\N	95
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	927.28	\N	95
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3392.6	3392.61	\N	11
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.99	155.42	155.99	\N	11
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101314	\N	11
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	927.28	925.48	927.28	\N	11
2025-11-04 17:28:00+00	BNB	1 minute	927.28	927.28	927.28	927.28	\N	2
2025-11-04 17:28:00+00	SOL	1 minute	155.99	155.99	155.99	155.99	\N	2
2025-11-04 17:28:00+00	ETH	1 minute	3392.61	3392.61	3392.61	3392.61	\N	2
2025-11-04 17:28:00+00	BTC	1 minute	101314	101314	101314	101314	\N	2
2025-11-04 17:28:00+00	BNB	1 minute	927.28	927.28	927.28	927.28	\N	5
2025-11-04 17:28:00+00	SOL	1 minute	155.99	155.99	155.99	155.99	\N	5
2025-11-04 17:28:00+00	ETH	1 minute	3392.61	3392.61	3392.61	3392.61	\N	5
2025-11-04 17:28:00+00	BTC	1 minute	101314	101314	101314	101314	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101314	\N	99
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3392.61	\N	99
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	155.99	\N	99
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	927.28	\N	99
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3392.6	3392.61	\N	15
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	155.99	155.42	155.99	\N	15
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101314	\N	15
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	927.28	925.48	927.28	\N	15
2025-11-04 17:28:00+00	BNB	1 minute	927.28	927.28	927.28	927.28	\N	5
2025-11-04 17:28:00+00	SOL	1 minute	155.99	155.99	155.99	155.99	\N	5
2025-11-04 17:28:00+00	ETH	1 minute	3392.61	3392.61	3392.61	3392.61	\N	5
2025-11-04 17:28:00+00	BTC	1 minute	101314	101314	101314	101314	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101340	\N	100
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3390.86	\N	100
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.14	\N	100
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	926.88	\N	100
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3390.86	3390.86	\N	16
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	156.14	155.42	156.14	\N	16
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101340	\N	16
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	927.28	925.48	926.88	\N	16
2025-11-04 17:29:00+00	BNB	1 minute	926.88	926.88	926.88	926.88	\N	2
2025-11-04 17:29:00+00	SOL	1 minute	156.14	156.14	156.14	156.14	\N	2
2025-11-04 17:29:00+00	ETH	1 minute	3390.86	3390.86	3390.86	3390.86	\N	2
2025-11-04 17:29:00+00	BTC	1 minute	101340	101340	101340	101340	\N	2
2025-11-04 17:29:00+00	BNB	1 minute	926.88	926.88	926.88	926.88	\N	5
2025-11-04 17:29:00+00	SOL	1 minute	156.14	156.14	156.14	156.14	\N	5
2025-11-04 17:29:00+00	ETH	1 minute	3390.86	3390.86	3390.86	3390.86	\N	5
2025-11-04 17:29:00+00	BTC	1 minute	101340	101340	101340	101340	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101340	\N	104
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3390.86	\N	104
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.14	\N	104
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	926.88	\N	104
2025-11-04 17:25:00+00	ETH	5 minutes	3400.21	3400.21	3390.86	3390.86	\N	20
2025-11-04 17:25:00+00	SOL	5 minutes	155.42	156.14	155.42	156.14	\N	20
2025-11-04 17:25:00+00	BTC	5 minutes	101387	101387	101174	101340	\N	20
2025-11-04 17:25:00+00	BNB	5 minutes	925.48	927.28	925.48	926.88	\N	20
2025-11-04 17:29:00+00	BNB	1 minute	926.88	926.88	926.88	926.88	\N	5
2025-11-04 17:29:00+00	SOL	1 minute	156.14	156.14	156.14	156.14	\N	5
2025-11-04 17:29:00+00	ETH	1 minute	3390.86	3390.86	3390.86	3390.86	\N	5
2025-11-04 17:29:00+00	BTC	1 minute	101340	101340	101340	101340	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101320	\N	105
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3386.08	\N	105
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.13	\N	105
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	924.82	\N	105
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3386.08	3386.08	3386.08	\N	1
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101320	101320	101320	\N	1
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.13	156.13	156.13	\N	1
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	924.82	924.82	924.82	\N	1
2025-11-04 17:31:00+00	BTC	1 minute	101320	101320	101320	101320	\N	2
2025-11-04 17:30:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	\N	1
2025-11-04 17:30:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	\N	1
2025-11-04 17:30:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	\N	1
2025-11-04 17:31:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	\N	2
2025-11-04 17:31:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	\N	2
2025-11-04 17:31:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	\N	2
2025-11-04 17:30:00+00	BTC	1 minute	101320	101320	101320	101320	\N	1
2025-11-04 17:31:00+00	BTC	1 minute	101320	101320	101320	101320	\N	5
2025-11-04 17:30:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	\N	1
2025-11-04 17:30:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	\N	1
2025-11-04 17:30:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	\N	1
2025-11-04 17:31:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	\N	5
2025-11-04 17:31:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	\N	5
2025-11-04 17:31:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	\N	5
2025-11-04 17:30:00+00	BTC	1 minute	101320	101320	101320	101320	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101320	\N	110
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3386.08	\N	110
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.13	\N	110
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	924.82	\N	110
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3386.08	3386.08	3386.08	\N	6
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101320	101320	101320	\N	6
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.13	156.13	156.13	\N	6
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	924.82	924.82	924.82	\N	6
2025-11-04 17:31:00+00	BTC	1 minute	101320	101320	101320	101320	\N	5
2025-11-04 17:31:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	\N	5
2025-11-04 17:31:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	\N	5
2025-11-04 17:31:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101443	\N	111
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3395.82	\N	111
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.52	\N	111
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	928.28	\N	111
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3395.82	3386.08	3395.82	\N	7
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101443	101320	101443	\N	7
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.52	156.13	156.52	\N	7
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	928.28	924.82	928.28	\N	7
2025-11-04 17:32:00+00	ETH	1 minute	3395.82	3395.82	3395.82	3395.82	\N	1
2025-11-04 17:32:00+00	BNB	1 minute	928.28	928.28	928.28	928.28	\N	1
2025-11-04 17:32:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	1
2025-11-04 17:32:00+00	BTC	1 minute	101443	101443	101443	101443	\N	1
2025-11-04 17:32:00+00	ETH	1 minute	3395.82	3395.82	3395.82	3395.82	\N	5
2025-11-04 17:32:00+00	BNB	1 minute	928.28	928.28	928.28	928.28	\N	5
2025-11-04 17:32:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	5
2025-11-04 17:32:00+00	BTC	1 minute	101443	101443	101443	101443	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101443	\N	115
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3395.82	\N	115
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.52	\N	115
2025-11-04 17:00:00+00	BNB	1 hour	929.67	929.67	913.01	928.28	\N	115
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3395.82	3386.08	3395.82	\N	11
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101443	101320	101443	\N	11
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.52	156.13	156.52	\N	11
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	928.28	924.82	928.28	\N	11
2025-11-04 17:32:00+00	ETH	1 minute	3395.82	3395.82	3395.82	3395.82	\N	5
2025-11-04 17:32:00+00	BNB	1 minute	928.28	928.28	928.28	928.28	\N	5
2025-11-04 17:32:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	5
2025-11-04 17:32:00+00	BTC	1 minute	101443	101443	101443	101443	\N	5
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3400.15	3386.08	3400.15	\N	12
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101444	101320	101444	\N	12
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.84	156.13	156.84	\N	12
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	932.48	924.82	932.48	\N	12
2025-11-04 17:34:00+00	SOL	1 minute	156.84	156.84	156.84	156.84	\N	1
2025-11-04 17:34:00+00	BTC	1 minute	101444	101444	101444	101444	\N	1
2025-11-04 17:34:00+00	BNB	1 minute	932.48	932.48	932.48	932.48	\N	1
2025-11-04 17:34:00+00	ETH	1 minute	3400.15	3400.15	3400.15	3400.15	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101444	\N	116
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3400.15	\N	116
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.84	\N	116
2025-11-04 17:00:00+00	BNB	1 hour	929.67	932.48	913.01	932.48	\N	116
2025-11-04 17:34:00+00	SOL	1 minute	156.84	156.84	156.84	156.84	\N	3
2025-11-04 17:34:00+00	BTC	1 minute	101444	101444	101444	101444	\N	3
2025-11-04 17:34:00+00	BNB	1 minute	932.48	932.48	932.48	932.48	\N	3
2025-11-04 17:34:00+00	ETH	1 minute	3400.15	3400.15	3400.15	3400.15	\N	3
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3400.15	3386.08	3400.15	\N	15
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101444	101320	101444	\N	15
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.84	156.13	156.84	\N	15
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	932.48	924.82	932.48	\N	15
2025-11-04 17:34:00+00	SOL	1 minute	156.84	156.84	156.84	156.84	\N	5
2025-11-04 17:34:00+00	BTC	1 minute	101444	101444	101444	101444	\N	5
2025-11-04 17:34:00+00	BNB	1 minute	932.48	932.48	932.48	932.48	\N	5
2025-11-04 17:34:00+00	ETH	1 minute	3400.15	3400.15	3400.15	3400.15	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101444	\N	120
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3400.15	\N	120
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.84	\N	120
2025-11-04 17:00:00+00	BNB	1 hour	929.67	932.48	913.01	932.48	\N	120
2025-11-04 17:30:00+00	ETH	5 minutes	3386.08	3400.15	3386.08	3400.15	\N	16
2025-11-04 17:30:00+00	BTC	5 minutes	101320	101444	101320	101444	\N	16
2025-11-04 17:30:00+00	SOL	5 minutes	156.13	156.84	156.13	156.84	\N	16
2025-11-04 17:30:00+00	BNB	5 minutes	924.82	932.48	924.82	932.48	\N	16
2025-11-04 17:35:00+00	BNB	1 minute	932.56	932.56	932.56	932.56	\N	1
2025-11-04 17:35:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	1
2025-11-04 17:35:00+00	BTC	1 minute	101497	101497	101497	101497	\N	1
2025-11-04 17:35:00+00	ETH	1 minute	3402.85	3402.85	3402.85	3402.85	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101497	\N	121
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3402.85	\N	121
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.92	\N	121
2025-11-04 17:00:00+00	BNB	1 hour	929.67	932.56	913.01	932.56	\N	121
2025-11-04 17:35:00+00	BNB	1 minute	932.56	932.56	932.56	932.56	\N	4
2025-11-04 17:35:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	4
2025-11-04 17:35:00+00	BTC	1 minute	101497	101497	101497	101497	\N	4
2025-11-04 17:34:00+00	SOL	1 minute	156.84	156.84	156.84	156.84	\N	5
2025-11-04 17:35:00+00	ETH	1 minute	3402.85	3402.85	3402.85	3402.85	\N	4
2025-11-04 17:34:00+00	BTC	1 minute	101444	101444	101444	101444	\N	5
2025-11-04 17:34:00+00	BNB	1 minute	932.48	932.48	932.48	932.48	\N	5
2025-11-04 17:34:00+00	ETH	1 minute	3400.15	3400.15	3400.15	3400.15	\N	5
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101497	101497	101497	\N	5
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	932.56	932.56	932.56	\N	5
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	156.92	156.92	156.92	\N	5
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3402.85	3402.85	3402.85	\N	5
2025-11-04 17:35:00+00	BNB	1 minute	932.56	932.56	932.56	932.56	\N	5
2025-11-04 17:35:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	5
2025-11-04 17:35:00+00	BTC	1 minute	101497	101497	101497	101497	\N	5
2025-11-04 17:35:00+00	ETH	1 minute	3402.85	3402.85	3402.85	3402.85	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101497	\N	125
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3402.85	\N	125
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.92	\N	125
2025-11-04 17:00:00+00	BNB	1 hour	929.67	932.56	913.01	932.56	\N	125
2025-11-04 17:35:00+00	BNB	1 minute	932.56	932.56	932.56	932.56	\N	5
2025-11-04 17:35:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	\N	5
2025-11-04 17:35:00+00	BTC	1 minute	101497	101497	101497	101497	\N	5
2025-11-04 17:35:00+00	ETH	1 minute	3402.85	3402.85	3402.85	3402.85	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101700	\N	126
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3406.56	\N	126
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.01	\N	126
2025-11-04 17:00:00+00	BNB	1 hour	929.67	934.04	913.01	934.04	\N	126
2025-11-04 17:37:00+00	BTC	1 minute	101700	101700	101700	101700	\N	1
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101700	101497	101700	\N	6
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	934.04	932.56	934.04	\N	6
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.01	156.92	157.01	\N	6
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3406.56	3402.85	3406.56	\N	6
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101700	\N	127
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3406.56	\N	127
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.01	\N	127
2025-11-04 17:00:00+00	BNB	1 hour	929.67	934.04	913.01	934.04	\N	127
2025-11-04 17:37:00+00	SOL	1 minute	157.01	157.01	157.01	157.01	\N	3
2025-11-04 17:37:00+00	BNB	1 minute	934.04	934.04	934.04	934.04	\N	3
2025-11-04 17:37:00+00	ETH	1 minute	3406.56	3406.56	3406.56	3406.56	\N	3
2025-11-04 17:37:00+00	BTC	1 minute	101700	101700	101700	101700	\N	3
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101700	101497	101700	\N	9
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	934.04	932.56	934.04	\N	9
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.01	156.92	157.01	\N	9
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3406.56	3402.85	3406.56	\N	9
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101700	\N	130
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3406.56	\N	130
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.01	\N	130
2025-11-04 17:00:00+00	BNB	1 hour	929.67	934.04	913.01	934.04	\N	130
2025-11-04 17:37:00+00	SOL	1 minute	157.01	157.01	157.01	157.01	\N	5
2025-11-04 17:37:00+00	BNB	1 minute	934.04	934.04	934.04	934.04	\N	5
2025-11-04 17:37:00+00	ETH	1 minute	3406.56	3406.56	3406.56	3406.56	\N	5
2025-11-04 17:37:00+00	BTC	1 minute	101700	101700	101700	101700	\N	5
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101700	101497	101700	\N	10
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	934.04	932.56	934.04	\N	10
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.01	156.92	157.01	\N	10
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3406.56	3402.85	3406.56	\N	10
2025-11-04 17:37:00+00	SOL	1 minute	157.01	157.01	157.01	157.01	\N	5
2025-11-04 17:37:00+00	BNB	1 minute	934.04	934.04	934.04	934.04	\N	5
2025-11-04 17:37:00+00	ETH	1 minute	3406.56	3406.56	3406.56	3406.56	\N	5
2025-11-04 17:37:00+00	BTC	1 minute	101700	101700	101700	101700	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101797	\N	132
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3413.64	\N	132
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.26	\N	132
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	935.33	\N	132
2025-11-04 17:38:00+00	BNB	1 minute	935.33	935.33	935.33	935.33	\N	3
2025-11-04 17:38:00+00	SOL	1 minute	157.26	157.26	157.26	157.26	\N	3
2025-11-04 17:38:00+00	BTC	1 minute	101797	101797	101797	101797	\N	3
2025-11-04 17:38:00+00	ETH	1 minute	3413.64	3413.64	3413.64	3413.64	\N	3
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101797	101497	101797	\N	14
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	935.33	932.56	935.33	\N	14
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.26	156.92	157.26	\N	14
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3413.64	3402.85	3413.64	\N	14
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101797	\N	134
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3413.64	\N	134
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.26	\N	134
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	935.33	\N	134
2025-11-04 17:38:00+00	BNB	1 minute	935.33	935.33	935.33	935.33	\N	4
2025-11-04 17:38:00+00	SOL	1 minute	157.26	157.26	157.26	157.26	\N	4
2025-11-04 17:38:00+00	BTC	1 minute	101797	101797	101797	101797	\N	4
2025-11-04 17:38:00+00	ETH	1 minute	3413.64	3413.64	3413.64	3413.64	\N	4
2025-11-04 17:38:00+00	BNB	1 minute	935.33	935.33	935.33	935.33	\N	4
2025-11-04 17:38:00+00	SOL	1 minute	157.26	157.26	157.26	157.26	\N	4
2025-11-04 17:38:00+00	BTC	1 minute	101797	101797	101797	101797	\N	4
2025-11-04 17:38:00+00	ETH	1 minute	3413.64	3413.64	3413.64	3413.64	\N	4
2025-11-04 17:39:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	\N	1
2025-11-04 17:39:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	\N	1
2025-11-04 17:39:00+00	BTC	1 minute	101728	101728	101728	101728	\N	1
2025-11-04 17:39:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101728	\N	135
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3411.59	\N	135
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.41	\N	135
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	935.05	\N	135
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101797	101497	101728	\N	15
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	935.33	932.56	935.05	\N	15
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.41	156.92	157.41	\N	15
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3413.64	3402.85	3411.59	\N	15
2025-11-04 17:39:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	\N	2
2025-11-04 17:39:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	\N	2
2025-11-04 17:39:00+00	BTC	1 minute	101728	101728	101728	101728	\N	2
2025-11-04 17:39:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	\N	2
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101728	\N	137
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3411.59	\N	137
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.41	\N	137
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	935.05	\N	137
2025-11-04 17:35:00+00	BTC	5 minutes	101497	101797	101497	101728	\N	16
2025-11-04 17:35:00+00	BNB	5 minutes	932.56	935.33	932.56	935.05	\N	16
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	935.05	935.05	\N	2
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3411.59	3411.59	\N	2
2025-11-04 17:35:00+00	SOL	5 minutes	156.92	157.41	156.92	157.41	\N	16
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101728	101728	\N	2
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.41	157.41	\N	2
2025-11-04 17:35:00+00	ETH	5 minutes	3402.85	3413.64	3402.85	3411.59	\N	16
2025-11-04 17:40:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	\N	4
2025-11-04 17:40:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	\N	4
2025-11-04 17:40:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	\N	4
2025-11-04 17:39:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	\N	2
2025-11-04 17:39:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	\N	2
2025-11-04 17:40:00+00	BTC	1 minute	101728	101728	101728	101728	\N	4
2025-11-04 17:39:00+00	BTC	1 minute	101728	101728	101728	101728	\N	2
2025-11-04 17:39:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	\N	2
2025-11-04 17:40:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	\N	4
2025-11-04 17:40:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	\N	4
2025-11-04 17:40:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	\N	4
2025-11-04 17:40:00+00	BTC	1 minute	101728	101728	101728	101728	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101728	\N	140
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3411.59	\N	140
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.41	\N	140
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	935.05	\N	140
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	935.05	935.05	\N	4
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3411.59	3411.59	\N	4
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101728	101728	\N	4
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.41	157.41	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101608	\N	141
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3404.1	\N	141
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.3	\N	141
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	933.38	\N	141
2025-11-04 17:41:00+00	BNB	1 minute	933.38	933.38	933.38	933.38	\N	1
2025-11-04 17:41:00+00	BTC	1 minute	101608	101608	101608	101608	\N	1
2025-11-04 17:41:00+00	SOL	1 minute	157.3	157.3	157.3	157.3	\N	1
2025-11-04 17:41:00+00	ETH	1 minute	3404.1	3404.1	3404.1	3404.1	\N	1
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	933.38	933.38	\N	5
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3404.1	3404.1	\N	5
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101608	101608	\N	5
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.3	157.3	\N	5
2025-11-04 17:41:00+00	BNB	1 minute	933.38	933.38	933.38	933.38	\N	3
2025-11-04 17:41:00+00	BTC	1 minute	101608	101608	101608	101608	\N	3
2025-11-04 17:41:00+00	SOL	1 minute	157.3	157.3	157.3	157.3	\N	3
2025-11-04 17:41:00+00	ETH	1 minute	3404.1	3404.1	3404.1	3404.1	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101608	\N	144
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3404.1	\N	144
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.3	\N	144
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	933.38	\N	144
2025-11-04 17:41:00+00	BNB	1 minute	933.38	933.38	933.38	933.38	\N	4
2025-11-04 17:41:00+00	BTC	1 minute	101608	101608	101608	101608	\N	4
2025-11-04 17:41:00+00	SOL	1 minute	157.3	157.3	157.3	157.3	\N	4
2025-11-04 17:41:00+00	ETH	1 minute	3404.1	3404.1	3404.1	3404.1	\N	4
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	933.38	933.38	\N	8
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3404.1	3404.1	\N	8
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101608	101608	\N	8
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.3	157.3	\N	8
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	931.59	931.59	\N	9
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3396.64	3396.64	\N	9
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101468	101468	\N	9
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.12	157.12	\N	9
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101468	\N	145
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3396.64	\N	145
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.12	\N	145
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	931.59	\N	145
2025-11-04 17:42:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	1
2025-11-04 17:42:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	1
2025-11-04 17:42:00+00	BTC	1 minute	101468	101468	101468	101468	\N	1
2025-11-04 17:42:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	1
2025-11-04 17:41:00+00	BNB	1 minute	933.38	933.38	933.38	933.38	\N	4
2025-11-04 17:42:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	1
2025-11-04 17:41:00+00	BTC	1 minute	101608	101608	101608	101608	\N	4
2025-11-04 17:41:00+00	SOL	1 minute	157.3	157.3	157.3	157.3	\N	4
2025-11-04 17:42:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	1
2025-11-04 17:42:00+00	BTC	1 minute	101468	101468	101468	101468	\N	1
2025-11-04 17:41:00+00	ETH	1 minute	3404.1	3404.1	3404.1	3404.1	\N	4
2025-11-04 17:42:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	1
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	931.59	931.59	\N	10
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3396.64	3396.64	\N	10
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101468	101468	\N	10
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.12	157.12	\N	10
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101468	\N	147
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3396.64	\N	147
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.12	\N	147
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	931.59	\N	147
2025-11-04 17:42:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	3
2025-11-04 17:43:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	1
2025-11-04 17:43:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	1
2025-11-04 17:43:00+00	BTC	1 minute	101468	101468	101468	101468	\N	1
2025-11-04 17:42:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	3
2025-11-04 17:43:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	1
2025-11-04 17:42:00+00	BTC	1 minute	101468	101468	101468	101468	\N	3
2025-11-04 17:42:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	3
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	931.59	931.59	\N	14
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3396.64	3396.64	\N	14
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101468	101468	\N	14
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	157.12	157.12	\N	14
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101468	\N	150
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3396.64	\N	150
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	157.12	\N	150
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	931.59	\N	150
2025-11-04 17:43:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	3
2025-11-04 17:43:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	3
2025-11-04 17:43:00+00	BTC	1 minute	101468	101468	101468	101468	\N	3
2025-11-04 17:43:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	3
2025-11-04 17:42:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	3
2025-11-04 17:43:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	\N	3
2025-11-04 17:43:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	3
2025-11-04 17:43:00+00	BTC	1 minute	101468	101468	101468	101468	\N	3
2025-11-04 17:42:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	3
2025-11-04 17:43:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	\N	3
2025-11-04 17:42:00+00	BTC	1 minute	101468	101468	101468	101468	\N	3
2025-11-04 17:42:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101334	\N	151
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3390.17	\N	151
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.97	\N	151
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	930.64	\N	151
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	930.64	930.64	\N	15
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3390.17	3390.17	\N	15
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101334	101334	\N	15
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	156.97	156.97	\N	15
2025-11-04 17:44:00+00	BTC	1 minute	101334	101334	101334	101334	\N	1
2025-11-04 17:44:00+00	BNB	1 minute	930.64	930.64	930.64	930.64	\N	1
2025-11-04 17:44:00+00	ETH	1 minute	3390.17	3390.17	3390.17	3390.17	\N	1
2025-11-04 17:44:00+00	SOL	1 minute	156.97	156.97	156.97	156.97	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101334	\N	153
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3390.17	\N	153
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.97	\N	153
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	930.64	\N	153
2025-11-04 17:40:00+00	BNB	5 minutes	935.05	935.05	930.64	930.64	\N	18
2025-11-04 17:40:00+00	ETH	5 minutes	3411.59	3411.59	3390.17	3390.17	\N	18
2025-11-04 17:40:00+00	BTC	5 minutes	101728	101728	101334	101334	\N	18
2025-11-04 17:40:00+00	SOL	5 minutes	157.41	157.41	156.97	156.97	\N	18
2025-11-04 17:44:00+00	BTC	1 minute	101334	101334	101334	101334	\N	4
2025-11-04 17:44:00+00	BNB	1 minute	930.64	930.64	930.64	930.64	\N	4
2025-11-04 17:44:00+00	ETH	1 minute	3390.17	3390.17	3390.17	3390.17	\N	4
2025-11-04 17:44:00+00	SOL	1 minute	156.97	156.97	156.97	156.97	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101334	\N	154
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3390.17	\N	154
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.97	\N	154
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	930.64	\N	154
2025-11-04 17:44:00+00	BTC	1 minute	101334	101334	101334	101334	\N	4
2025-11-04 17:44:00+00	BNB	1 minute	930.64	930.64	930.64	930.64	\N	4
2025-11-04 17:44:00+00	ETH	1 minute	3390.17	3390.17	3390.17	3390.17	\N	4
2025-11-04 17:44:00+00	SOL	1 minute	156.97	156.97	156.97	156.97	\N	4
2025-11-04 17:45:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	1
2025-11-04 17:45:00+00	BTC	1 minute	101341	101341	101341	101341	\N	1
2025-11-04 17:45:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	1
2025-11-04 17:45:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	1
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3387.51	3387.51	3387.51	\N	1
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101341	101341	101341	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101341	\N	155
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.51	\N	155
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.87	\N	155
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.5	\N	155
2025-11-04 17:45:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	3
2025-11-04 17:45:00+00	BTC	1 minute	101341	101341	101341	101341	\N	3
2025-11-04 17:45:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	3
2025-11-04 17:45:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	3
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.87	156.87	\N	4
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	928.5	928.5	928.5	\N	4
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3387.51	3387.51	3387.51	\N	4
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101341	101341	101341	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101341	\N	159
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.51	\N	159
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.87	\N	159
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.5	\N	159
2025-11-04 17:45:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	4
2025-11-04 17:46:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	2
2025-11-04 17:46:00+00	BTC	1 minute	101341	101341	101341	101341	\N	2
2025-11-04 17:46:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	2
2025-11-04 17:45:00+00	BTC	1 minute	101341	101341	101341	101341	\N	4
2025-11-04 17:45:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	4
2025-11-04 17:45:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	4
2025-11-04 17:46:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	2
2025-11-04 17:45:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	4
2025-11-04 17:46:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	2
2025-11-04 17:46:00+00	BTC	1 minute	101341	101341	101341	101341	\N	2
2025-11-04 17:46:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	\N	2
2025-11-04 17:45:00+00	BTC	1 minute	101341	101341	101341	101341	\N	4
2025-11-04 17:45:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	\N	4
2025-11-04 17:45:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	4
2025-11-04 17:46:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	\N	2
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.87	156.87	\N	6
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	928.5	928.5	928.5	\N	6
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3387.51	3387.51	3387.51	\N	6
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101341	101341	101341	\N	6
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101341	\N	160
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.51	\N	160
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.87	\N	160
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.5	\N	160
2025-11-04 17:47:00+00	BTC	1 minute	101374	101374	101374	101374	\N	1
2025-11-04 17:47:00+00	ETH	1 minute	3388.28	3388.28	3388.28	3388.28	\N	1
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.76	156.76	\N	7
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	929.21	928.5	929.21	\N	7
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3388.28	3387.51	3388.28	\N	7
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101374	101341	101374	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101374	\N	162
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3388.28	\N	162
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.76	\N	162
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.21	\N	162
2025-11-04 17:47:00+00	BNB	1 minute	929.21	929.21	929.21	929.21	\N	5
2025-11-04 17:47:00+00	SOL	1 minute	156.76	156.76	156.76	156.76	\N	5
2025-11-04 17:47:00+00	BTC	1 minute	101374	101374	101374	101374	\N	5
2025-11-04 17:47:00+00	ETH	1 minute	3388.28	3388.28	3388.28	3388.28	\N	5
2025-11-04 17:47:00+00	BNB	1 minute	929.21	929.21	929.21	929.21	\N	5
2025-11-04 17:47:00+00	SOL	1 minute	156.76	156.76	156.76	156.76	\N	5
2025-11-04 17:47:00+00	BTC	1 minute	101374	101374	101374	101374	\N	5
2025-11-04 17:47:00+00	ETH	1 minute	3388.28	3388.28	3388.28	3388.28	\N	5
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.76	156.76	\N	11
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	929.21	928.5	929.21	\N	11
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3388.28	3387.51	3388.28	\N	11
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101374	101341	101374	\N	11
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101374	\N	165
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3388.28	\N	165
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.76	\N	165
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.21	\N	165
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101330	\N	166
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.79	\N	166
2025-11-04 17:48:00+00	BTC	1 minute	101330	101330	101330	101330	\N	1
2025-11-04 17:48:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	1
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3388.28	3387.51	3387.79	\N	12
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101374	101330	101330	\N	12
2025-11-04 17:48:00+00	BTC	1 minute	101330	101330	101330	101330	\N	2
2025-11-04 17:48:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	2
2025-11-04 17:48:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	2
2025-11-04 17:48:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	2
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101330	\N	168
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.79	\N	168
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.7	\N	168
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.03	\N	168
2025-11-04 17:48:00+00	BTC	1 minute	101330	101330	101330	101330	\N	3
2025-11-04 17:49:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	1
2025-11-04 17:48:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	3
2025-11-04 17:49:00+00	BTC	1 minute	101330	101330	101330	101330	\N	1
2025-11-04 17:48:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	3
2025-11-04 17:48:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	3
2025-11-04 17:49:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	1
2025-11-04 17:49:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	1
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.7	156.7	\N	16
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	929.21	928.5	929.03	\N	16
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3388.28	3387.51	3387.79	\N	16
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101374	101330	101330	\N	16
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101330	\N	171
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3387.79	\N	171
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.7	\N	171
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.03	\N	171
2025-11-04 17:49:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	3
2025-11-04 17:49:00+00	BTC	1 minute	101330	101330	101330	101330	\N	3
2025-11-04 17:49:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	3
2025-11-04 17:49:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	3
2025-11-04 17:45:00+00	SOL	5 minutes	156.87	156.87	156.7	156.7	\N	17
2025-11-04 17:45:00+00	BNB	5 minutes	928.5	929.21	928.5	929.03	\N	17
2025-11-04 17:45:00+00	ETH	5 minutes	3387.51	3388.28	3387.51	3387.79	\N	17
2025-11-04 17:45:00+00	BTC	5 minutes	101341	101374	101330	101330	\N	17
2025-11-04 17:48:00+00	BTC	1 minute	101330	101330	101330	101330	\N	3
2025-11-04 17:49:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	3
2025-11-04 17:48:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	3
2025-11-04 17:49:00+00	BTC	1 minute	101330	101330	101330	101330	\N	3
2025-11-04 17:48:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	3
2025-11-04 17:48:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	\N	3
2025-11-04 17:49:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	\N	3
2025-11-04 17:49:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	3
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101221	\N	172
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3382.93	\N	172
2025-11-04 17:50:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	1
2025-11-04 17:50:00+00	ETH	1 minute	3382.93	3382.93	3382.93	3382.93	\N	1
2025-11-04 17:50:00+00	BNB	1 minute	928.12	928.12	928.12	928.12	\N	1
2025-11-04 17:50:00+00	BTC	1 minute	101221	101221	101221	101221	\N	1
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3382.93	3382.93	3382.93	\N	2
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101221	101221	101221	\N	2
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.52	156.52	156.52	\N	2
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	928.12	928.12	928.12	\N	2
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101221	\N	175
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3382.93	\N	175
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.52	\N	175
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.12	\N	175
2025-11-04 17:50:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	4
2025-11-04 17:50:00+00	ETH	1 minute	3382.93	3382.93	3382.93	3382.93	\N	4
2025-11-04 17:50:00+00	BNB	1 minute	928.12	928.12	928.12	928.12	\N	4
2025-11-04 17:50:00+00	BTC	1 minute	101221	101221	101221	101221	\N	4
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3382.93	3382.93	3382.93	\N	4
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101221	101221	101221	\N	4
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.52	156.52	156.52	\N	4
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	928.12	928.12	928.12	\N	4
2025-11-04 17:50:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	\N	4
2025-11-04 17:50:00+00	ETH	1 minute	3382.93	3382.93	3382.93	3382.93	\N	4
2025-11-04 17:50:00+00	BNB	1 minute	928.12	928.12	928.12	928.12	\N	4
2025-11-04 17:50:00+00	BTC	1 minute	101221	101221	101221	101221	\N	4
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3382.93	3386.7	\N	5
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101221	101278	\N	5
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.64	\N	5
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	929.03	\N	5
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101278	\N	176
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3386.7	\N	176
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.64	\N	176
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.03	\N	176
2025-11-04 17:51:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	1
2025-11-04 17:51:00+00	BTC	1 minute	101278	101278	101278	101278	\N	1
2025-11-04 17:51:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	1
2025-11-04 17:51:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	1
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3382.93	3386.7	\N	7
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101221	101278	\N	7
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.64	\N	7
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	929.03	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101278	\N	179
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3386.7	\N	179
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.64	\N	179
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.03	\N	179
2025-11-04 17:52:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	1
2025-11-04 17:52:00+00	BTC	1 minute	101278	101278	101278	101278	\N	1
2025-11-04 17:52:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	1
2025-11-04 17:51:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	4
2025-11-04 17:51:00+00	BTC	1 minute	101278	101278	101278	101278	\N	4
2025-11-04 17:51:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	4
2025-11-04 17:51:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	4
2025-11-04 17:52:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	1
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3382.93	3386.7	\N	10
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101221	101278	\N	10
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.64	\N	10
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	929.03	\N	10
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101278	\N	181
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3386.7	\N	181
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.64	\N	181
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	929.03	\N	181
2025-11-04 17:52:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	2
2025-11-04 17:52:00+00	BTC	1 minute	101278	101278	101278	101278	\N	2
2025-11-04 17:52:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	2
2025-11-04 17:52:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	2
2025-11-04 17:52:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	2
2025-11-04 17:52:00+00	BTC	1 minute	101278	101278	101278	101278	\N	2
2025-11-04 17:52:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	2
2025-11-04 17:51:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	\N	4
2025-11-04 17:51:00+00	BTC	1 minute	101278	101278	101278	101278	\N	4
2025-11-04 17:51:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	\N	4
2025-11-04 17:51:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	4
2025-11-04 17:52:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	\N	2
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3382.93	3383.33	\N	11
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101221	101249	\N	11
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.54	\N	11
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	928.63	\N	11
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101249	\N	182
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3383.33	\N	182
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.54	\N	182
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.63	\N	182
2025-11-04 17:53:00+00	SOL	1 minute	156.54	156.54	156.54	156.54	\N	2
2025-11-04 17:53:00+00	BNB	1 minute	928.63	928.63	928.63	928.63	\N	2
2025-11-04 17:53:00+00	BTC	1 minute	101249	101249	101249	101249	\N	2
2025-11-04 17:53:00+00	ETH	1 minute	3383.33	3383.33	3383.33	3383.33	\N	2
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3382.93	3383.33	\N	15
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101221	101249	\N	15
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.54	\N	15
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	928.63	\N	15
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101249	\N	186
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3383.33	\N	186
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.54	\N	186
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.63	\N	186
2025-11-04 17:53:00+00	SOL	1 minute	156.54	156.54	156.54	156.54	\N	5
2025-11-04 17:53:00+00	BNB	1 minute	928.63	928.63	928.63	928.63	\N	5
2025-11-04 17:53:00+00	BTC	1 minute	101249	101249	101249	101249	\N	5
2025-11-04 17:53:00+00	ETH	1 minute	3383.33	3383.33	3383.33	3383.33	\N	5
2025-11-04 17:53:00+00	SOL	1 minute	156.54	156.54	156.54	156.54	\N	5
2025-11-04 17:53:00+00	BNB	1 minute	928.63	928.63	928.63	928.63	\N	5
2025-11-04 17:53:00+00	BTC	1 minute	101249	101249	101249	101249	\N	5
2025-11-04 17:53:00+00	ETH	1 minute	3383.33	3383.33	3383.33	3383.33	\N	5
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101192	101192	\N	16
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101192	\N	187
2025-11-04 17:54:00+00	BTC	1 minute	101192	101192	101192	101192	\N	1
2025-11-04 17:54:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	\N	1
2025-11-04 17:54:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	\N	1
2025-11-04 17:54:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	\N	1
2025-11-04 17:50:00+00	ETH	5 minutes	3382.93	3386.7	3381.24	3381.24	\N	19
2025-11-04 17:50:00+00	BTC	5 minutes	101221	101278	101192	101192	\N	19
2025-11-04 17:50:00+00	SOL	5 minutes	156.52	156.64	156.52	156.56	\N	19
2025-11-04 17:50:00+00	BNB	5 minutes	928.12	929.03	928.12	928.44	\N	19
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101192	\N	191
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3381.24	\N	191
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.56	\N	191
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.44	\N	191
2025-11-04 17:55:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	\N	2
2025-11-04 17:55:00+00	BTC	1 minute	101192	101192	101192	101192	\N	2
2025-11-04 17:54:00+00	BTC	1 minute	101192	101192	101192	101192	\N	4
2025-11-04 17:54:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	\N	4
2025-11-04 17:55:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	\N	2
2025-11-04 17:54:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	\N	4
2025-11-04 17:55:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	\N	2
2025-11-04 17:54:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	\N	4
2025-11-04 17:55:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	\N	2
2025-11-04 17:55:00+00	BTC	1 minute	101192	101192	101192	101192	\N	2
2025-11-04 17:54:00+00	BTC	1 minute	101192	101192	101192	101192	\N	4
2025-11-04 17:54:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	\N	4
2025-11-04 17:55:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	\N	2
2025-11-04 17:54:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	\N	4
2025-11-04 17:55:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	\N	2
2025-11-04 17:54:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	\N	4
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.56	156.56	\N	2
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	928.44	928.44	\N	2
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101192	101192	\N	2
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3381.24	3381.24	\N	2
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101192	\N	192
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3373.05	3381.24	\N	192
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.56	\N	192
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	928.44	\N	192
2025-11-04 17:56:00+00	BNB	1 minute	927.14	927.14	927.14	927.14	\N	1
2025-11-04 17:56:00+00	ETH	1 minute	3371.4	3371.4	3371.4	3371.4	\N	1
2025-11-04 17:56:00+00	BTC	1 minute	101110	101110	101110	101110	\N	1
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.44	156.44	\N	4
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	927.14	927.14	\N	4
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101110	101110	\N	4
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3371.4	3371.4	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101110	\N	195
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3371.4	3371.4	\N	195
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.44	\N	195
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	927.14	\N	195
2025-11-04 17:56:00+00	BNB	1 minute	927.14	927.14	927.14	927.14	\N	4
2025-11-04 17:56:00+00	ETH	1 minute	3371.4	3371.4	3371.4	3371.4	\N	4
2025-11-04 17:56:00+00	BTC	1 minute	101110	101110	101110	101110	\N	4
2025-11-04 17:56:00+00	SOL	1 minute	156.44	156.44	156.44	156.44	\N	4
2025-11-04 17:56:00+00	BNB	1 minute	927.14	927.14	927.14	927.14	\N	5
2025-11-04 17:56:00+00	ETH	1 minute	3371.4	3371.4	3371.4	3371.4	\N	5
2025-11-04 17:56:00+00	BTC	1 minute	101110	101110	101110	101110	\N	5
2025-11-04 17:56:00+00	SOL	1 minute	156.44	156.44	156.44	156.44	\N	5
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.44	156.44	\N	7
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	927.14	927.14	\N	7
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101110	101110	\N	7
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3371.4	3371.4	\N	7
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101110	\N	197
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3371.4	3371.4	\N	197
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.44	\N	197
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	927.14	\N	197
2025-11-04 17:56:00+00	BNB	1 minute	927.14	927.14	927.14	927.14	\N	5
2025-11-04 17:56:00+00	ETH	1 minute	3371.4	3371.4	3371.4	3371.4	\N	5
2025-11-04 17:56:00+00	BTC	1 minute	101110	101110	101110	101110	\N	5
2025-11-04 17:56:00+00	SOL	1 minute	156.44	156.44	156.44	156.44	\N	5
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.32	156.32	\N	8
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	925.46	925.46	\N	8
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101078	101078	\N	8
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3367.83	3367.83	\N	8
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101078	\N	199
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3367.83	3367.83	\N	199
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.32	\N	199
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	925.46	\N	199
2025-11-04 17:57:00+00	BTC	1 minute	101078	101078	101078	101078	\N	3
2025-11-04 17:57:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	\N	3
2025-11-04 17:57:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	\N	3
2025-11-04 17:57:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	\N	3
2025-11-04 17:58:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	\N	3
2025-11-04 17:58:00+00	BTC	1 minute	101078	101078	101078	101078	\N	3
2025-11-04 17:57:00+00	BTC	1 minute	101078	101078	101078	101078	\N	3
2025-11-04 17:57:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	\N	3
2025-11-04 17:58:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	\N	3
2025-11-04 17:57:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	\N	3
2025-11-04 17:58:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	\N	3
2025-11-04 17:57:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	\N	3
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.32	156.32	\N	13
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	925.46	925.46	\N	13
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101078	101078	\N	13
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3367.83	3367.83	\N	13
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101078	\N	203
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3367.83	3367.83	\N	203
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.32	\N	203
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	925.46	\N	203
2025-11-04 17:58:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	\N	3
2025-11-04 17:58:00+00	BTC	1 minute	101078	101078	101078	101078	\N	3
2025-11-04 17:58:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	\N	3
2025-11-04 17:58:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	\N	3
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	\N	1
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	\N	1
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	\N	1
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	\N	1
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101097	\N	204
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3367.8	3367.8	\N	204
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.18	\N	204
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	925.17	\N	204
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.18	156.18	\N	14
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	925.17	925.17	\N	14
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101078	101097	\N	14
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3367.8	3367.8	\N	14
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	\N	3
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	\N	3
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	\N	3
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	\N	3
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	\N	4
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	\N	4
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	\N	4
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	\N	4
2025-11-04 17:00:00+00	BTC	1 hour	102187	102187	101040	101097	\N	208
2025-11-04 17:00:00+00	ETH	1 hour	3428.85	3428.85	3367.8	3367.8	\N	208
2025-11-04 17:00:00+00	SOL	1 hour	158.37	158.37	154.13	156.18	\N	208
2025-11-04 17:00:00+00	BNB	1 hour	929.67	935.33	913.01	925.17	\N	208
2025-11-04 17:55:00+00	SOL	5 minutes	156.56	156.56	156.18	156.18	\N	18
2025-11-04 17:55:00+00	BNB	5 minutes	928.44	928.44	925.17	925.17	\N	18
2025-11-04 17:55:00+00	BTC	5 minutes	101192	101192	101078	101097	\N	18
2025-11-04 17:55:00+00	ETH	5 minutes	3381.24	3381.24	3367.8	3367.8	\N	18
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	\N	5
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	\N	5
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	\N	5
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	\N	5
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3372.99	3372.99	\N	1
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	101112	101112	\N	1
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	926.62	926.62	\N	1
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	926.62	926.62	\N	1
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3372.99	3372.99	\N	1
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	101112	101112	\N	1
2025-11-04 18:01:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	2
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	\N	5
2025-11-04 18:00:00+00	BTC	1 minute	101112	101112	101112	101112	\N	1
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	\N	5
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	\N	5
2025-11-04 18:00:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	1
2025-11-04 18:00:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	1
2025-11-04 18:01:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	2
2025-11-04 18:01:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	2
2025-11-04 18:01:00+00	BTC	1 minute	101112	101112	101112	101112	\N	2
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	\N	5
2025-11-04 18:00:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	1
2025-11-04 18:01:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	4
2025-11-04 18:00:00+00	BTC	1 minute	101112	101112	101112	101112	\N	1
2025-11-04 18:00:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	1
2025-11-04 18:00:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	1
2025-11-04 18:01:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	4
2025-11-04 18:01:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	4
2025-11-04 18:01:00+00	BTC	1 minute	101112	101112	101112	101112	\N	4
2025-11-04 18:00:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	1
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3372.99	3372.99	\N	6
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	101112	101112	\N	6
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	926.62	926.62	\N	6
2025-11-04 18:00:00+00	SOL	5 minutes	156.27	156.27	156.27	156.27	\N	6
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	156.27	156.27	\N	6
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	926.62	926.62	\N	6
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3372.99	3372.99	\N	6
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	101112	101112	\N	6
2025-11-04 18:01:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	5
2025-11-04 18:01:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	5
2025-11-04 18:01:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	5
2025-11-04 18:01:00+00	BTC	1 minute	101112	101112	101112	101112	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	156.2	156.2	\N	7
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	925.69	925.69	\N	7
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3368.87	3368.87	\N	7
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100966	100966	\N	7
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3368.87	3368.87	\N	7
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	100966	100966	\N	7
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	925.69	925.69	\N	7
2025-11-04 18:00:00+00	SOL	5 minutes	156.27	156.27	156.2	156.2	\N	7
2025-11-04 18:02:00+00	BTC	1 minute	100966	100966	100966	100966	\N	4
2025-11-04 18:02:00+00	SOL	1 minute	156.2	156.2	156.2	156.2	\N	4
2025-11-04 18:01:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	\N	5
2025-11-04 18:01:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	\N	5
2025-11-04 18:02:00+00	ETH	1 minute	3368.87	3368.87	3368.87	3368.87	\N	4
2025-11-04 18:02:00+00	BNB	1 minute	925.69	925.69	925.69	925.69	\N	4
2025-11-04 18:01:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	\N	5
2025-11-04 18:01:00+00	BTC	1 minute	101112	101112	101112	101112	\N	5
2025-11-04 18:02:00+00	BTC	1 minute	100966	100966	100966	100966	\N	5
2025-11-04 18:02:00+00	SOL	1 minute	156.2	156.2	156.2	156.2	\N	5
2025-11-04 18:02:00+00	ETH	1 minute	3368.87	3368.87	3368.87	3368.87	\N	5
2025-11-04 18:02:00+00	BNB	1 minute	925.69	925.69	925.69	925.69	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	156.2	156.2	\N	11
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	925.69	925.69	\N	11
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3368.87	3368.87	\N	11
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100966	100966	\N	11
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3368.87	3368.87	\N	11
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	100966	100966	\N	11
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	925.69	925.69	\N	11
2025-11-04 18:00:00+00	SOL	5 minutes	156.27	156.27	156.2	156.2	\N	11
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	156.04	156.04	\N	12
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	924.4	924.4	\N	12
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3366.88	3366.88	\N	12
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100951	100951	\N	12
2025-11-04 18:04:00+00	BTC	1 minute	100951	100951	100951	100951	\N	1
2025-11-04 18:04:00+00	ETH	1 minute	3366.88	3366.88	3366.88	3366.88	\N	1
2025-11-04 18:04:00+00	SOL	1 minute	156.04	156.04	156.04	156.04	\N	1
2025-11-04 18:04:00+00	BNB	1 minute	924.4	924.4	924.4	924.4	\N	1
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3366.88	3366.88	\N	12
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	100951	100951	\N	12
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	924.4	924.4	\N	12
2025-11-04 18:00:00+00	SOL	5 minutes	156.27	156.27	156.04	156.04	\N	12
2025-11-04 18:02:00+00	BTC	1 minute	100966	100966	100966	100966	\N	5
2025-11-04 18:02:00+00	SOL	1 minute	156.2	156.2	156.2	156.2	\N	5
2025-11-04 18:04:00+00	BTC	1 minute	100951	100951	100951	100951	\N	4
2025-11-04 18:02:00+00	ETH	1 minute	3368.87	3368.87	3368.87	3368.87	\N	5
2025-11-04 18:04:00+00	ETH	1 minute	3366.88	3366.88	3366.88	3366.88	\N	4
2025-11-04 18:02:00+00	BNB	1 minute	925.69	925.69	925.69	925.69	\N	5
2025-11-04 18:04:00+00	SOL	1 minute	156.04	156.04	156.04	156.04	\N	4
2025-11-04 18:04:00+00	BNB	1 minute	924.4	924.4	924.4	924.4	\N	4
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	156.04	156.04	\N	16
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	924.4	924.4	\N	16
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3366.88	3366.88	\N	16
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100951	100951	\N	16
2025-11-04 18:04:00+00	BTC	1 minute	100951	100951	100951	100951	\N	5
2025-11-04 18:04:00+00	ETH	1 minute	3366.88	3366.88	3366.88	3366.88	\N	5
2025-11-04 18:04:00+00	SOL	1 minute	156.04	156.04	156.04	156.04	\N	5
2025-11-04 18:04:00+00	BNB	1 minute	924.4	924.4	924.4	924.4	\N	5
2025-11-04 18:00:00+00	ETH	5 minutes	3372.99	3372.99	3366.88	3366.88	\N	16
2025-11-04 18:00:00+00	BTC	5 minutes	101112	101112	100951	100951	\N	16
2025-11-04 18:00:00+00	BNB	5 minutes	926.62	926.62	924.4	924.4	\N	16
2025-11-04 18:00:00+00	SOL	5 minutes	156.27	156.27	156.04	156.04	\N	16
2025-11-04 18:05:00+00	SOL	1 minute	155.66	155.66	155.66	155.66	\N	1
2025-11-04 18:05:00+00	ETH	1 minute	3359.13	3359.13	3359.13	3359.13	\N	1
2025-11-04 18:05:00+00	BNB	1 minute	922.91	922.91	922.91	922.91	\N	1
2025-11-04 18:05:00+00	BTC	1 minute	100854	100854	100854	100854	\N	1
2025-11-04 18:05:00+00	SOL	5 minutes	155.66	155.66	155.66	155.66	\N	1
2025-11-04 18:05:00+00	BNB	5 minutes	922.91	922.91	922.91	922.91	\N	1
2025-11-04 18:05:00+00	ETH	5 minutes	3359.13	3359.13	3359.13	3359.13	\N	1
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100854	100854	100854	\N	1
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.66	155.66	\N	17
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	922.91	\N	17
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3359.13	3359.13	\N	17
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100854	100854	\N	17
2025-11-04 18:05:00+00	SOL	1 minute	155.66	155.66	155.66	155.66	\N	4
2025-11-04 18:05:00+00	ETH	1 minute	3359.13	3359.13	3359.13	3359.13	\N	4
2025-11-04 18:04:00+00	BTC	1 minute	100951	100951	100951	100951	\N	5
2025-11-04 18:04:00+00	ETH	1 minute	3366.88	3366.88	3366.88	3366.88	\N	5
2025-11-04 18:05:00+00	BNB	1 minute	922.91	922.91	922.91	922.91	\N	4
2025-11-04 18:04:00+00	SOL	1 minute	156.04	156.04	156.04	156.04	\N	5
2025-11-04 18:04:00+00	BNB	1 minute	924.4	924.4	924.4	924.4	\N	5
2025-11-04 18:05:00+00	BTC	1 minute	100854	100854	100854	100854	\N	4
2025-11-04 18:05:00+00	SOL	1 minute	155.66	155.66	155.66	155.66	\N	5
2025-11-04 18:05:00+00	ETH	1 minute	3359.13	3359.13	3359.13	3359.13	\N	5
2025-11-04 18:05:00+00	BNB	1 minute	922.91	922.91	922.91	922.91	\N	5
2025-11-04 18:05:00+00	BTC	1 minute	100854	100854	100854	100854	\N	5
2025-11-04 18:05:00+00	SOL	5 minutes	155.66	155.66	155.66	155.66	\N	5
2025-11-04 18:05:00+00	BNB	5 minutes	922.91	922.91	922.91	922.91	\N	5
2025-11-04 18:05:00+00	ETH	5 minutes	3359.13	3359.13	3359.13	3359.13	\N	5
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100854	100854	100854	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.66	155.66	\N	21
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	922.91	\N	21
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3359.13	3359.13	\N	21
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100854	100854	\N	21
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	\N	1
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100844	\N	22
2025-11-04 18:05:00+00	ETH	5 minutes	3359.13	3359.13	3351.7	3351.7	\N	6
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100854	100844	100844	\N	6
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	\N	2
2025-11-04 18:05:00+00	SOL	1 minute	155.66	155.66	155.66	155.66	\N	5
2025-11-04 18:05:00+00	ETH	1 minute	3359.13	3359.13	3359.13	3359.13	\N	5
2025-11-04 18:07:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	2
2025-11-04 18:07:00+00	ETH	1 minute	3351.7	3351.7	3351.7	3351.7	\N	2
2025-11-04 18:05:00+00	BNB	1 minute	922.91	922.91	922.91	922.91	\N	5
2025-11-04 18:07:00+00	SOL	1 minute	155.61	155.61	155.61	155.61	\N	2
2025-11-04 18:05:00+00	BTC	1 minute	100854	100854	100854	100854	\N	5
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	\N	3
2025-11-04 18:07:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	3
2025-11-04 18:07:00+00	ETH	1 minute	3351.7	3351.7	3351.7	3351.7	\N	3
2025-11-04 18:07:00+00	SOL	1 minute	155.61	155.61	155.61	155.61	\N	3
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.61	155.61	\N	25
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.29	\N	25
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3351.7	\N	25
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100844	\N	25
2025-11-04 18:05:00+00	SOL	5 minutes	155.66	155.66	155.61	155.61	\N	10
2025-11-04 18:05:00+00	BNB	5 minutes	922.91	923.29	922.91	923.29	\N	10
2025-11-04 18:05:00+00	ETH	5 minutes	3359.13	3359.13	3351.7	3351.7	\N	10
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100854	100844	100844	\N	10
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	\N	5
2025-11-04 18:07:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	5
2025-11-04 18:07:00+00	ETH	1 minute	3351.7	3351.7	3351.7	3351.7	\N	5
2025-11-04 18:07:00+00	SOL	1 minute	155.61	155.61	155.61	155.61	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.61	155.61	\N	26
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.29	\N	26
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3351.7	\N	26
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100844	\N	26
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	\N	5
2025-11-04 18:07:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	5
2025-11-04 18:07:00+00	ETH	1 minute	3351.7	3351.7	3351.7	3351.7	\N	5
2025-11-04 18:07:00+00	SOL	1 minute	155.61	155.61	155.61	155.61	\N	5
2025-11-04 18:08:00+00	BTC	1 minute	100863	100863	100863	100863	\N	1
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.29	\N	27
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100863	\N	27
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100863	100844	100863	\N	11
2025-11-04 18:08:00+00	ETH	1 minute	3354.29	3354.29	3354.29	3354.29	\N	3
2025-11-04 18:08:00+00	BNB	1 minute	923.79	923.79	923.79	923.79	\N	3
2025-11-04 18:08:00+00	BTC	1 minute	100863	100863	100863	100863	\N	3
2025-11-04 18:08:00+00	SOL	1 minute	155.6	155.6	155.6	155.6	\N	3
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.6	155.6	\N	30
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.79	\N	30
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.29	\N	30
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100863	\N	30
2025-11-04 18:05:00+00	SOL	5 minutes	155.66	155.66	155.6	155.6	\N	15
2025-11-04 18:05:00+00	BNB	5 minutes	922.91	923.79	922.91	923.79	\N	15
2025-11-04 18:05:00+00	ETH	5 minutes	3359.13	3359.13	3351.7	3354.29	\N	15
2025-11-04 18:05:00+00	BTC	5 minutes	100854	100863	100844	100863	\N	15
2025-11-04 18:08:00+00	ETH	1 minute	3354.29	3354.29	3354.29	3354.29	\N	5
2025-11-04 18:08:00+00	BNB	1 minute	923.79	923.79	923.79	923.79	\N	5
2025-11-04 18:08:00+00	BTC	1 minute	100863	100863	100863	100863	\N	5
2025-11-04 18:08:00+00	SOL	1 minute	155.6	155.6	155.6	155.6	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.6	155.6	\N	31
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.79	\N	31
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.29	\N	31
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100844	100863	\N	31
2025-11-04 18:08:00+00	ETH	1 minute	3354.29	3354.29	3354.29	3354.29	\N	5
2025-11-04 18:08:00+00	BNB	1 minute	923.79	923.79	923.79	923.79	\N	5
2025-11-04 18:08:00+00	BTC	1 minute	100863	100863	100863	100863	\N	5
2025-11-04 18:08:00+00	SOL	1 minute	155.6	155.6	155.6	155.6	\N	5
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100782	100782	100782	\N	1
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3353.91	3353.91	3353.91	\N	1
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.49	155.49	\N	1
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	923.29	923.29	923.29	\N	1
2025-11-04 18:10:00+00	SOL	1 minute	155.49	155.49	155.49	155.49	\N	1
2025-11-04 18:10:00+00	ETH	1 minute	3353.91	3353.91	3353.91	3353.91	\N	1
2025-11-04 18:10:00+00	BTC	1 minute	100782	100782	100782	100782	\N	1
2025-11-04 18:10:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	1
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.49	155.49	\N	32
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.29	\N	32
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3353.91	\N	32
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100782	\N	32
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100782	100782	100782	\N	3
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3353.91	3353.91	3353.91	\N	3
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.49	155.49	\N	3
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	923.29	923.29	923.29	\N	3
2025-11-04 18:10:00+00	SOL	1 minute	155.49	155.49	155.49	155.49	\N	4
2025-11-04 18:10:00+00	ETH	1 minute	3353.91	3353.91	3353.91	3353.91	\N	4
2025-11-04 18:10:00+00	BTC	1 minute	100782	100782	100782	100782	\N	4
2025-11-04 18:10:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	4
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.49	155.49	\N	36
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.29	\N	36
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3353.91	\N	36
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100782	\N	36
2025-11-04 18:10:00+00	SOL	1 minute	155.49	155.49	155.49	155.49	\N	5
2025-11-04 18:10:00+00	ETH	1 minute	3353.91	3353.91	3353.91	3353.91	\N	5
2025-11-04 18:10:00+00	BTC	1 minute	100782	100782	100782	100782	\N	5
2025-11-04 18:10:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	5
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100782	100782	100782	\N	5
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3353.91	3353.91	3353.91	\N	5
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.49	155.49	\N	5
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	923.29	923.29	923.29	\N	5
2025-11-04 18:10:00+00	SOL	1 minute	155.49	155.49	155.49	155.49	\N	5
2025-11-04 18:10:00+00	ETH	1 minute	3353.91	3353.91	3353.91	3353.91	\N	5
2025-11-04 18:10:00+00	BTC	1 minute	100782	100782	100782	100782	\N	5
2025-11-04 18:10:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.46	155.46	\N	37
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	924.54	\N	37
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3361.35	\N	37
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100980	\N	37
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100980	\N	6
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3361.35	\N	6
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.46	155.46	\N	6
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	923.29	924.54	\N	6
2025-11-04 18:11:00+00	BNB	1 minute	924.54	924.54	924.54	924.54	\N	2
2025-11-04 18:11:00+00	SOL	1 minute	155.46	155.46	155.46	155.46	\N	2
2025-11-04 18:11:00+00	ETH	1 minute	3361.35	3361.35	3361.35	3361.35	\N	2
2025-11-04 18:11:00+00	BTC	1 minute	100980	100980	100980	100980	\N	2
2025-11-04 18:11:00+00	BNB	1 minute	924.54	924.54	924.54	924.54	\N	5
2025-11-04 18:11:00+00	SOL	1 minute	155.46	155.46	155.46	155.46	\N	5
2025-11-04 18:11:00+00	ETH	1 minute	3361.35	3361.35	3361.35	3361.35	\N	5
2025-11-04 18:11:00+00	BTC	1 minute	100980	100980	100980	100980	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.46	155.46	\N	41
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	924.54	\N	41
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3361.35	\N	41
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100980	\N	41
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100980	\N	10
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3361.35	\N	10
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.46	155.46	\N	10
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	923.29	924.54	\N	10
2025-11-04 18:11:00+00	BNB	1 minute	924.54	924.54	924.54	924.54	\N	5
2025-11-04 18:11:00+00	SOL	1 minute	155.46	155.46	155.46	155.46	\N	5
2025-11-04 18:11:00+00	ETH	1 minute	3361.35	3361.35	3361.35	3361.35	\N	5
2025-11-04 18:11:00+00	BTC	1 minute	100980	100980	100980	100980	\N	5
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100921	\N	11
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100921	\N	42
2025-11-04 18:13:00+00	ETH	1 minute	3357.66	3357.66	3357.66	3357.66	\N	1
2025-11-04 18:13:00+00	BNB	1 minute	923.41	923.41	923.41	923.41	\N	1
2025-11-04 18:13:00+00	BTC	1 minute	100921	100921	100921	100921	\N	1
2025-11-04 18:13:00+00	SOL	1 minute	155.35	155.35	155.35	155.35	\N	1
2025-11-04 18:13:00+00	ETH	1 minute	3357.66	3357.66	3357.66	3357.66	\N	4
2025-11-04 18:13:00+00	BNB	1 minute	923.41	923.41	923.41	923.41	\N	4
2025-11-04 18:13:00+00	BTC	1 minute	100921	100921	100921	100921	\N	4
2025-11-04 18:13:00+00	SOL	1 minute	155.35	155.35	155.35	155.35	\N	4
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100921	\N	15
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3357.66	\N	15
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.35	155.35	\N	15
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	923.29	923.41	\N	15
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.35	155.35	\N	46
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.91	923.41	\N	46
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3357.66	\N	46
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100921	\N	46
2025-11-04 18:13:00+00	ETH	1 minute	3357.66	3357.66	3357.66	3357.66	\N	5
2025-11-04 18:13:00+00	BNB	1 minute	923.41	923.41	923.41	923.41	\N	5
2025-11-04 18:13:00+00	BTC	1 minute	100921	100921	100921	100921	\N	5
2025-11-04 18:13:00+00	SOL	1 minute	155.35	155.35	155.35	155.35	\N	5
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100885	\N	16
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3355.43	\N	16
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.08	155.08	\N	16
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	922.7	922.7	\N	16
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.08	155.08	\N	47
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.7	922.7	\N	47
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3355.43	\N	47
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100885	\N	47
2025-11-04 18:14:00+00	BNB	1 minute	922.7	922.7	922.7	922.7	\N	1
2025-11-04 18:14:00+00	ETH	1 minute	3355.43	3355.43	3355.43	3355.43	\N	1
2025-11-04 18:14:00+00	SOL	1 minute	155.08	155.08	155.08	155.08	\N	1
2025-11-04 18:14:00+00	BTC	1 minute	100885	100885	100885	100885	\N	1
2025-11-04 18:13:00+00	ETH	1 minute	3357.66	3357.66	3357.66	3357.66	\N	5
2025-11-04 18:14:00+00	BNB	1 minute	922.7	922.7	922.7	922.7	\N	2
2025-11-04 18:13:00+00	BNB	1 minute	923.41	923.41	923.41	923.41	\N	5
2025-11-04 18:14:00+00	ETH	1 minute	3355.43	3355.43	3355.43	3355.43	\N	2
2025-11-04 18:14:00+00	SOL	1 minute	155.08	155.08	155.08	155.08	\N	2
2025-11-04 18:13:00+00	BTC	1 minute	100921	100921	100921	100921	\N	5
2025-11-04 18:13:00+00	SOL	1 minute	155.35	155.35	155.35	155.35	\N	5
2025-11-04 18:14:00+00	BTC	1 minute	100885	100885	100885	100885	\N	2
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100885	\N	18
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3355.43	\N	18
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.08	155.08	\N	18
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	922.7	922.7	\N	18
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.08	155.08	\N	51
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.7	922.7	\N	51
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3355.43	\N	51
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100885	\N	51
2025-11-04 18:14:00+00	BNB	1 minute	922.7	922.7	922.7	922.7	\N	5
2025-11-04 18:14:00+00	ETH	1 minute	3355.43	3355.43	3355.43	3355.43	\N	5
2025-11-04 18:14:00+00	SOL	1 minute	155.08	155.08	155.08	155.08	\N	5
2025-11-04 18:14:00+00	BTC	1 minute	100885	100885	100885	100885	\N	5
2025-11-04 18:10:00+00	BTC	5 minutes	100782	100980	100782	100885	\N	20
2025-11-04 18:10:00+00	ETH	5 minutes	3353.91	3361.35	3353.91	3355.43	\N	20
2025-11-04 18:10:00+00	SOL	5 minutes	155.49	155.49	155.08	155.08	\N	20
2025-11-04 18:10:00+00	BNB	5 minutes	923.29	924.54	922.7	922.7	\N	20
2025-11-04 18:14:00+00	BNB	1 minute	922.7	922.7	922.7	922.7	\N	5
2025-11-04 18:14:00+00	ETH	1 minute	3355.43	3355.43	3355.43	3355.43	\N	5
2025-11-04 18:14:00+00	SOL	1 minute	155.08	155.08	155.08	155.08	\N	5
2025-11-04 18:14:00+00	BTC	1 minute	100885	100885	100885	100885	\N	5
2025-11-04 18:16:00+00	ETH	1 minute	3354.19	3354.19	3354.19	3354.19	\N	1
2025-11-04 18:16:00+00	BNB	1 minute	922.4	922.4	922.4	922.4	\N	1
2025-11-04 18:16:00+00	SOL	1 minute	155.01	155.01	155.01	155.01	\N	1
2025-11-04 18:16:00+00	BTC	1 minute	100866	100866	100866	100866	\N	1
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3354.19	3354.19	\N	1
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	155.01	155.01	\N	1
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.4	922.4	922.4	\N	1
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100866	100866	\N	1
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.01	155.01	\N	52
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.4	922.4	\N	52
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.19	\N	52
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100866	\N	52
2025-11-04 18:16:00+00	ETH	1 minute	3354.19	3354.19	3354.19	3354.19	\N	2
2025-11-04 18:16:00+00	BNB	1 minute	922.4	922.4	922.4	922.4	\N	2
2025-11-04 18:16:00+00	SOL	1 minute	155.01	155.01	155.01	155.01	\N	2
2025-11-04 18:16:00+00	BTC	1 minute	100866	100866	100866	100866	\N	2
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3354.19	3354.19	\N	3
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	155.01	155.01	\N	3
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.4	922.4	922.4	\N	3
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100866	100866	\N	3
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.01	155.01	\N	55
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.4	922.4	\N	55
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.19	\N	55
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100866	\N	55
2025-11-04 18:16:00+00	ETH	1 minute	3354.19	3354.19	3354.19	3354.19	\N	5
2025-11-04 18:16:00+00	BNB	1 minute	922.4	922.4	922.4	922.4	\N	5
2025-11-04 18:16:00+00	SOL	1 minute	155.01	155.01	155.01	155.01	\N	5
2025-11-04 18:16:00+00	BTC	1 minute	100866	100866	100866	100866	\N	5
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3354.19	3354.19	\N	5
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	155.01	155.01	\N	5
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.4	922.4	922.4	\N	5
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100866	100866	\N	5
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	155.01	155.01	\N	56
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.4	922.4	\N	56
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3351.7	3354.19	\N	56
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100782	100866	\N	56
2025-11-04 18:16:00+00	ETH	1 minute	3354.19	3354.19	3354.19	3354.19	\N	5
2025-11-04 18:16:00+00	BNB	1 minute	922.4	922.4	922.4	922.4	\N	5
2025-11-04 18:16:00+00	SOL	1 minute	155.01	155.01	155.01	155.01	\N	5
2025-11-04 18:16:00+00	BTC	1 minute	100866	100866	100866	100866	\N	5
2025-11-04 18:17:00+00	BNB	1 minute	922.73	922.73	922.73	922.73	\N	1
2025-11-04 18:17:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	\N	1
2025-11-04 18:17:00+00	BTC	1 minute	100775	100775	100775	100775	\N	1
2025-11-04 18:17:00+00	ETH	1 minute	3349.73	3349.73	3349.73	3349.73	\N	1
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3349.73	3349.73	\N	6
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	154.9	154.9	\N	6
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.73	922.4	922.73	\N	6
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100775	100775	\N	6
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	154.9	154.9	\N	58
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.4	922.73	\N	58
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3349.73	3349.73	\N	58
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100775	100775	\N	58
2025-11-04 18:17:00+00	BNB	1 minute	922.73	922.73	922.73	922.73	\N	4
2025-11-04 18:17:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	\N	4
2025-11-04 18:17:00+00	BTC	1 minute	100775	100775	100775	100775	\N	4
2025-11-04 18:17:00+00	ETH	1 minute	3349.73	3349.73	3349.73	3349.73	\N	4
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3349.73	3349.73	\N	9
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	154.9	154.9	\N	9
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.73	922.4	922.73	\N	9
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100775	100775	\N	9
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	154.9	154.9	\N	60
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	922.4	922.73	\N	60
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3349.73	3349.73	\N	60
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100775	100775	\N	60
2025-11-04 18:17:00+00	BNB	1 minute	922.73	922.73	922.73	922.73	\N	4
2025-11-04 18:17:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	\N	4
2025-11-04 18:17:00+00	BTC	1 minute	100775	100775	100775	100775	\N	4
2025-11-04 18:17:00+00	ETH	1 minute	3349.73	3349.73	3349.73	3349.73	\N	4
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	154.72	154.72	\N	61
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	920.36	920.36	\N	61
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3340.6	3340.6	\N	61
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100602	100602	\N	61
2025-11-04 18:18:00+00	SOL	1 minute	154.72	154.72	154.72	154.72	\N	1
2025-11-04 18:18:00+00	BTC	1 minute	100602	100602	100602	100602	\N	1
2025-11-04 18:18:00+00	BNB	1 minute	920.36	920.36	920.36	920.36	\N	1
2025-11-04 18:18:00+00	ETH	1 minute	3340.6	3340.6	3340.6	3340.6	\N	1
2025-11-04 18:15:00+00	ETH	5 minutes	3354.19	3354.19	3340.6	3340.6	\N	10
2025-11-04 18:15:00+00	SOL	5 minutes	155.01	155.01	154.72	154.72	\N	10
2025-11-04 18:15:00+00	BNB	5 minutes	922.4	922.73	920.36	920.36	\N	10
2025-11-04 18:15:00+00	BTC	5 minutes	100866	100866	100602	100602	\N	10
2025-11-04 18:00:00+00	SOL	1 hour	156.27	156.27	154.72	154.72	\N	62
2025-11-04 18:00:00+00	BNB	1 hour	926.62	926.62	920.36	920.36	\N	62
2025-11-04 18:00:00+00	ETH	1 hour	3372.99	3372.99	3340.6	3340.6	\N	62
2025-11-04 18:00:00+00	BTC	1 hour	101112	101112	100602	100602	\N	62
2025-11-04 18:19:00+00	ETH	1 minute	3340.6	3340.6	3340.6	3340.6	\N	2
2025-11-04 18:18:00+00	SOL	1 minute	154.72	154.72	154.72	154.72	\N	2
2025-11-04 18:18:00+00	BTC	1 minute	100602	100602	100602	100602	\N	2
2025-11-04 18:18:00+00	BNB	1 minute	920.36	920.36	920.36	920.36	\N	2
2025-11-04 18:18:00+00	ETH	1 minute	3340.6	3340.6	3340.6	3340.6	\N	2
2025-11-04 18:19:00+00	SOL	1 minute	154.72	154.72	154.72	154.72	\N	2
\.


--
-- Data for Name: _hyper_2_2_chunk; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: crypto
--

COPY _timescaledb_internal._hyper_2_2_chunk (ts, symbol, "window", sma20, sma50, ema12, ema26, rsi14, vol1h) FROM stdin;
2025-11-04 16:10:00+00	ETH	1 minute	3506.93	3506.93	3506.93	3506.93	\N	\N
2025-11-04 16:10:00+00	SOL	1 minute	161.97	161.97	161.97	161.97	\N	\N
2025-11-04 16:10:00+00	BNB	1 minute	951.6	951.6	951.6	951.6	\N	\N
2025-11-04 16:10:00+00	BTC	1 minute	103215	103215	103215	103215	\N	\N
2025-11-04 16:11:00+00	SOL	1 minute	161.93	161.93	161.93	161.93	\N	\N
2025-11-04 16:11:00+00	BNB	1 minute	950.92	950.92	950.92	950.92	\N	\N
2025-11-04 16:11:00+00	BTC	1 minute	103225	103225	103225	103225	\N	\N
2025-11-04 16:11:00+00	ETH	1 minute	3504.1	3504.1	3504.1	3504.1	\N	\N
2025-11-04 16:29:00+00	SOL	1 minute	160.4	160.4	160.4	160.4	NaN	NaN
2025-11-04 16:29:00+00	ETH	1 minute	3473.05	3473.05	3473.05	3473.05	NaN	NaN
2025-11-04 16:29:00+00	BTC	1 minute	102699	102699	102699	102699	NaN	NaN
2025-11-04 16:29:00+00	BNB	1 minute	942.23	942.23	942.23	942.23	NaN	NaN
2025-11-04 16:30:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	NaN	NaN
2025-11-04 16:30:00+00	BTC	1 minute	102689	102689	102689	102689	NaN	NaN
2025-11-04 16:31:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	NaN	NaN
2025-11-04 16:30:00+00	BNB	1 minute	942.56	942.56	942.56	942.56	NaN	NaN
2025-11-04 16:31:00+00	BTC	1 minute	102689	102689	102689	102689	NaN	NaN
2025-11-04 16:30:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	NaN	NaN
2025-11-04 16:31:00+00	ETH	1 minute	3474.18	3474.18	3474.18	3474.18	NaN	NaN
2025-11-04 16:31:00+00	SOL	1 minute	160.45	160.45	160.45	160.45	NaN	NaN
2025-11-04 16:32:00+00	BNB	1 minute	943.36	943.36	943.36	943.36	NaN	NaN
2025-11-04 16:32:00+00	BTC	1 minute	102735	102735	102735	102735	NaN	NaN
2025-11-04 16:32:00+00	SOL	1 minute	160.55	160.55	160.55	160.55	NaN	NaN
2025-11-04 16:32:00+00	ETH	1 minute	3478.23	3478.23	3478.23	3478.23	NaN	NaN
2025-11-04 16:33:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	NaN	NaN
2025-11-04 16:33:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	NaN	NaN
2025-11-04 16:33:00+00	BTC	1 minute	102831	102831	102831	102831	NaN	NaN
2025-11-04 16:33:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	NaN	NaN
2025-11-04 16:34:00+00	BNB	1 minute	944.31	944.31	944.31	944.31	NaN	NaN
2025-11-04 16:34:00+00	BTC	1 minute	102831	102831	102831	102831	NaN	NaN
2025-11-04 16:34:00+00	SOL	1 minute	160.61	160.61	160.61	160.61	NaN	NaN
2025-11-04 16:34:00+00	ETH	1 minute	3481.47	3481.47	3481.47	3481.47	NaN	NaN
2025-11-04 16:35:00+00	ETH	1 minute	3477.9	3477.9	3477.9	3477.9	NaN	NaN
2025-11-04 16:35:00+00	BTC	1 minute	102765	102765	102765	102765	NaN	NaN
2025-11-04 16:35:00+00	SOL	1 minute	160.6	160.6	160.6	160.6	NaN	NaN
2025-11-04 16:35:00+00	BNB	1 minute	942.29	942.29	942.29	942.29	NaN	NaN
2025-11-04 16:36:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	NaN	NaN
2025-11-04 16:36:00+00	BTC	1 minute	102649	102649	102649	102649	NaN	NaN
2025-11-04 16:36:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	NaN	NaN
2025-11-04 16:36:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	NaN	NaN
2025-11-04 16:37:00+00	BNB	1 minute	941.61	941.61	941.61	941.61	NaN	NaN
2025-11-04 16:37:00+00	SOL	1 minute	160.59	160.59	160.59	160.59	NaN	NaN
2025-11-04 16:37:00+00	BTC	1 minute	102649	102649	102649	102649	NaN	NaN
2025-11-04 16:37:00+00	ETH	1 minute	3474.37	3474.37	3474.37	3474.37	NaN	NaN
2025-11-04 16:38:00+00	BNB	1 minute	941.84	941.84	941.84	941.84	NaN	NaN
2025-11-04 16:38:00+00	SOL	1 minute	160.67	160.67	160.67	160.67	NaN	NaN
2025-11-04 16:38:00+00	ETH	1 minute	3473.4	3473.4	3473.4	3473.4	NaN	NaN
2025-11-04 16:38:00+00	BTC	1 minute	102682	102682	102682	102682	NaN	NaN
2025-11-04 16:39:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	NaN	NaN
2025-11-04 16:39:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	NaN	NaN
2025-11-04 16:39:00+00	BTC	1 minute	102674	102674	102674	102674	NaN	NaN
2025-11-04 16:40:00+00	ETH	1 minute	3467.43	3467.43	3467.43	3467.43	NaN	NaN
2025-11-04 16:40:00+00	BTC	1 minute	102674	102674	102674	102674	NaN	NaN
2025-11-04 16:40:00+00	BNB	1 minute	941.05	941.05	941.05	941.05	NaN	NaN
2025-11-04 16:40:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	NaN	NaN
2025-11-04 16:39:00+00	SOL	1 minute	160.63	160.63	160.63	160.63	NaN	NaN
2025-11-04 16:41:00+00	ETH	1 minute	3464.95	3464.95	3464.95	3464.95	NaN	NaN
2025-11-04 16:41:00+00	BNB	1 minute	940.63	940.63	940.63	940.63	NaN	NaN
2025-11-04 16:41:00+00	SOL	1 minute	160.42	160.42	160.42	160.42	NaN	NaN
2025-11-04 16:41:00+00	BTC	1 minute	102700	102700	102700	102700	NaN	NaN
2025-11-04 16:43:00+00	SOL	1 minute	160.36	160.36	160.36	160.36	NaN	NaN
2025-11-04 16:43:00+00	BNB	1 minute	940.35	940.35	940.35	940.35	NaN	NaN
2025-11-04 16:43:00+00	ETH	1 minute	3463.52	3463.52	3463.52	3463.52	NaN	NaN
2025-11-04 16:43:00+00	BTC	1 minute	102739	102739	102739	102739	NaN	NaN
2025-11-04 16:44:00+00	BTC	1 minute	102757	102757	102757	102757	NaN	NaN
2025-11-04 16:44:00+00	ETH	1 minute	3464.25	3464.25	3464.25	3464.25	NaN	NaN
2025-11-04 16:44:00+00	SOL	1 minute	160.24	160.24	160.24	160.24	NaN	NaN
2025-11-04 16:44:00+00	BNB	1 minute	938.9	938.9	938.9	938.9	NaN	NaN
2025-11-04 16:46:00+00	SOL	1 minute	159.93	159.93	159.93	159.93	NaN	NaN
2025-11-04 16:46:00+00	ETH	1 minute	3460.93	3460.93	3460.93	3460.93	NaN	NaN
2025-11-04 16:46:00+00	BNB	1 minute	936.95	936.95	936.95	936.95	NaN	NaN
2025-11-04 16:46:00+00	BTC	1 minute	102684	102684	102684	102684	NaN	NaN
2025-11-04 16:47:00+00	BTC	1 minute	102657	102657	102657	102657	NaN	NaN
2025-11-04 16:47:00+00	ETH	1 minute	3458.92	3458.92	3458.92	3458.92	NaN	NaN
2025-11-04 16:47:00+00	BNB	1 minute	935.98	935.98	935.98	935.98	NaN	NaN
2025-11-04 16:47:00+00	SOL	1 minute	159.78	159.78	159.78	159.78	NaN	NaN
2025-11-04 16:49:00+00	BNB	1 minute	934.65	934.65	934.65	934.65	NaN	NaN
2025-11-04 16:49:00+00	BTC	1 minute	102608	102608	102608	102608	NaN	NaN
2025-11-04 16:49:00+00	ETH	1 minute	3454.46	3454.46	3454.46	3454.46	NaN	NaN
2025-11-04 16:49:00+00	SOL	1 minute	159.48	159.48	159.48	159.48	NaN	NaN
2025-11-04 16:50:00+00	ETH	1 minute	3452.5	3452.5	3452.5	3452.5	NaN	NaN
2025-11-04 16:50:00+00	BNB	1 minute	932.52	932.52	932.52	932.52	NaN	NaN
2025-11-04 16:50:00+00	SOL	1 minute	159.1	159.1	159.1	159.1	NaN	NaN
2025-11-04 16:50:00+00	BTC	1 minute	102560	102560	102560	102560	NaN	NaN
2025-11-04 16:52:00+00	BNB	1 minute	930.57	930.57	930.57	930.57	NaN	NaN
2025-11-04 16:52:00+00	ETH	1 minute	3444.38	3444.38	3444.38	3444.38	NaN	NaN
2025-11-04 16:52:00+00	BTC	1 minute	102472	102472	102472	102472	NaN	NaN
2025-11-04 16:52:00+00	SOL	1 minute	158.92	158.92	158.92	158.92	NaN	NaN
2025-11-04 16:53:00+00	BTC	1 minute	102301	102301	102301	102301	NaN	NaN
2025-11-04 16:53:00+00	BNB	1 minute	929.53	929.53	929.53	929.53	NaN	NaN
2025-11-04 16:53:00+00	SOL	1 minute	158.59	158.59	158.59	158.59	NaN	NaN
2025-11-04 16:53:00+00	ETH	1 minute	3433.49	3433.49	3433.49	3433.49	NaN	NaN
2025-11-04 16:55:00+00	ETH	1 minute	3437.79	3437.79	3437.79	3437.79	NaN	NaN
2025-11-04 16:55:00+00	BTC	1 minute	102337	102337	102337	102337	NaN	NaN
2025-11-04 16:55:00+00	SOL	1 minute	158.57	158.57	158.57	158.57	NaN	NaN
2025-11-04 16:55:00+00	BNB	1 minute	930.81	930.81	930.81	930.81	NaN	NaN
2025-11-04 16:56:00+00	BTC	1 minute	102422	102422	102422	102422	NaN	NaN
2025-11-04 16:56:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	NaN	NaN
2025-11-04 16:56:00+00	ETH	1 minute	3443.81	3443.81	3443.81	3443.81	NaN	NaN
2025-11-04 16:56:00+00	SOL	1 minute	158.55	158.55	158.55	158.55	NaN	NaN
2025-11-04 16:58:00+00	ETH	1 minute	3443.92	3443.92	3443.92	3443.92	NaN	NaN
2025-11-04 16:58:00+00	BNB	1 minute	931.98	931.98	931.98	931.98	NaN	NaN
2025-11-04 16:58:00+00	BTC	1 minute	102411	102411	102411	102411	NaN	NaN
2025-11-04 16:58:00+00	SOL	1 minute	158.53	158.53	158.53	158.53	NaN	NaN
2025-11-04 16:59:00+00	SOL	1 minute	158.47	158.47	158.47	158.47	NaN	NaN
2025-11-04 16:59:00+00	BNB	1 minute	930.2	930.2	930.2	930.2	NaN	NaN
2025-11-04 16:59:00+00	BTC	1 minute	102277	102277	102277	102277	NaN	NaN
2025-11-04 16:59:00+00	ETH	1 minute	3433.15	3433.15	3433.15	3433.15	NaN	NaN
2025-11-04 17:01:00+00	ETH	1 minute	3428.85	3428.85	3428.8499999999995	3428.85	NaN	NaN
2025-11-04 17:01:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	NaN	NaN
2025-11-04 17:00:00+00	BNB	1 minute	929.67	929.67	929.67	929.67	NaN	NaN
2025-11-04 17:00:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	NaN	NaN
2025-11-04 17:00:00+00	ETH	1 minute	3428.85	3428.85	3428.85	3428.85	NaN	NaN
2025-11-04 17:00:00+00	BTC	1 minute	102187	102187	102187	102187	NaN	NaN
2025-11-04 17:01:00+00	BTC	1 minute	102187	102187	102187	102187	NaN	NaN
2025-11-04 17:01:00+00	SOL	1 minute	158.37	158.37	158.37	158.37	NaN	NaN
2025-11-04 17:02:00+00	BTC	1 minute	102128	102128	102128	102128	NaN	NaN
2025-11-04 17:02:00+00	SOL	1 minute	158.18	158.18	158.18	158.18	NaN	NaN
2025-11-04 17:02:00+00	BNB	1 minute	928.23	928.23	928.23	928.23	NaN	NaN
2025-11-04 17:02:00+00	ETH	1 minute	3422.02	3422.02	3422.02	3422.02	NaN	NaN
2025-11-04 17:04:00+00	BTC	1 minute	102019	102019	102019	102019	NaN	NaN
2025-11-04 17:03:00+00	BTC	1 minute	102019	102019	102019	102019	NaN	NaN
2025-11-04 17:04:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	NaN	NaN
2025-11-04 17:03:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	NaN	NaN
2025-11-04 17:03:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	NaN	NaN
2025-11-04 17:03:00+00	ETH	1 minute	3420.99	3420.99	3420.99	3420.99	NaN	NaN
2025-11-04 17:04:00+00	BNB	1 minute	927.31	927.31	927.31	927.31	NaN	NaN
2025-11-04 17:04:00+00	SOL	1 minute	157.94	157.94	157.94	157.94	NaN	NaN
2025-11-04 17:05:00+00	BNB	1 minute	924.76	924.76	924.76	924.76	NaN	NaN
2025-11-04 17:05:00+00	ETH	1 minute	3418.86	3418.86	3418.86	3418.86	NaN	NaN
2025-11-04 17:05:00+00	SOL	1 minute	157.76	157.76	157.76	157.76	NaN	NaN
2025-11-04 17:05:00+00	BTC	1 minute	101931	101931	101931	101931	NaN	NaN
2025-11-04 17:06:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	NaN	NaN
2025-11-04 17:06:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	NaN	NaN
2025-11-04 17:06:00+00	BTC	1 minute	101761	101761	101761	101761	NaN	NaN
2025-11-04 17:06:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	NaN	NaN
2025-11-04 17:07:00+00	BNB	1 minute	921.44	921.44	921.44	921.44	NaN	NaN
2025-11-04 17:08:00+00	BNB	1 minute	922.38	922.38	922.38	922.38	NaN	NaN
2025-11-04 17:08:00+00	BTC	1 minute	101789	101789	101789	101789	NaN	NaN
2025-11-04 17:07:00+00	SOL	1 minute	157.35	157.35	157.35	157.35	NaN	NaN
2025-11-04 17:07:00+00	ETH	1 minute	3408.45	3408.45	3408.45	3408.45	NaN	NaN
2025-11-04 17:07:00+00	BTC	1 minute	101761	101761	101761	101761	NaN	NaN
2025-11-04 17:08:00+00	ETH	1 minute	3409.94	3409.94	3409.94	3409.94	NaN	NaN
2025-11-04 17:08:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	NaN	NaN
2025-11-04 17:09:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	NaN	NaN
2025-11-04 17:10:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	NaN	NaN
2025-11-04 17:10:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	NaN	NaN
2025-11-04 17:09:00+00	SOL	1 minute	156.48	156.48	156.48	156.48	NaN	NaN
2025-11-04 17:09:00+00	ETH	1 minute	3405.42	3405.42	3405.42	3405.42	NaN	NaN
2025-11-04 17:09:00+00	BTC	1 minute	101770	101770	101770	101770	NaN	NaN
2025-11-04 17:10:00+00	BTC	1 minute	101770	101770	101770	101770	NaN	NaN
2025-11-04 17:10:00+00	BNB	1 minute	922.3	922.3	922.3	922.3	NaN	NaN
2025-11-04 17:11:00+00	BNB	1 minute	921.84	921.84	921.84	921.84	NaN	NaN
2025-11-04 17:11:00+00	SOL	1 minute	156.25	156.25	156.25	156.25	NaN	NaN
2025-11-04 17:11:00+00	BTC	1 minute	101604	101604	101604	101604	NaN	NaN
2025-11-04 17:11:00+00	ETH	1 minute	3398.3	3398.3	3398.3	3398.3	NaN	NaN
2025-11-04 17:12:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	NaN	NaN
2025-11-04 17:13:00+00	BNB	1 minute	916.58	916.58	916.58	916.58	NaN	NaN
2025-11-04 17:13:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	NaN	NaN
2025-11-04 17:12:00+00	SOL	1 minute	155.56	155.56	155.56	155.56	NaN	NaN
2025-11-04 17:13:00+00	BTC	1 minute	101332	101332	101332	101332	NaN	NaN
2025-11-04 17:12:00+00	BTC	1 minute	101332	101332	101332	101332	NaN	NaN
2025-11-04 17:12:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	NaN	NaN
2025-11-04 17:13:00+00	ETH	1 minute	3389.34	3389.34	3389.34	3389.34	NaN	NaN
2025-11-04 17:15:00+00	BTC	1 minute	101315.5	101315.5	101304.76923076922	101302.29629629629	NaN	NaN
2025-11-04 17:15:00+00	SOL	1 minute	155.15	155.15	155.21230769230772	155.2266666666667	NaN	NaN
2025-11-04 17:14:00+00	SOL	1 minute	155.24	155.24	155.24	155.24	NaN	NaN
2025-11-04 17:15:00+00	BNB	1 minute	916.165	916.165	915.8223076923077	915.7433333333333	NaN	NaN
2025-11-04 17:14:00+00	ETH	1 minute	3387.11	3387.11	3387.11	3387.11	NaN	NaN
2025-11-04 17:14:00+00	BTC	1 minute	101300	101300	101300	101300	NaN	NaN
2025-11-04 17:14:00+00	BNB	1 minute	915.67	915.67	915.67	915.67	NaN	NaN
2025-11-04 17:15:00+00	ETH	1 minute	3387.325	3387.325	3387.1761538461537	3387.141851851852	NaN	NaN
2025-11-04 17:16:00+00	BTC	1 minute	101331	101331	101331	101331	NaN	NaN
2025-11-04 17:16:00+00	ETH	1 minute	3387.54	3387.54	3387.54	3387.54	NaN	NaN
2025-11-04 17:16:00+00	BNB	1 minute	916.66	916.66	916.66	916.66	NaN	NaN
2025-11-04 17:16:00+00	SOL	1 minute	155.06	155.06	155.06	155.06	NaN	NaN
2025-11-04 17:17:00+00	SOL	1 minute	154.32	154.32	154.32	154.32	NaN	NaN
2025-11-04 17:17:00+00	BNB	1 minute	916.88	916.88	916.88	916.88	NaN	NaN
2025-11-04 17:17:00+00	ETH	1 minute	3380.44	3380.44	3380.44	3380.44	NaN	NaN
2025-11-04 17:17:00+00	BTC	1 minute	101257	101257	101257	101257	NaN	NaN
2025-11-04 17:19:00+00	BTC	1 minute	101078	101078	101078	101078	NaN	NaN
2025-11-04 17:18:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	NaN	NaN
2025-11-04 17:19:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	NaN	NaN
2025-11-04 17:18:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	NaN	NaN
2025-11-04 17:19:00+00	SOL	1 minute	154.13	154.13	154.13	154.13	NaN	NaN
2025-11-04 17:18:00+00	BTC	1 minute	101078	101078	101078	101078	NaN	NaN
2025-11-04 17:18:00+00	ETH	1 minute	3373.05	3373.05	3373.05	3373.05	NaN	NaN
2025-11-04 17:19:00+00	BNB	1 minute	913.01	913.01	913.01	913.01	NaN	NaN
2025-11-04 17:20:00+00	SOL	1 minute	154.22	154.22	154.22	154.22	NaN	NaN
2025-11-04 17:20:00+00	ETH	1 minute	3380.61	3380.61	3380.61	3380.61	NaN	NaN
2025-11-04 17:20:00+00	BTC	1 minute	101117	101117	101117	101117	NaN	NaN
2025-11-04 17:20:00+00	BNB	1 minute	915.23	915.23	915.23	915.23	NaN	NaN
2025-11-04 17:22:00+00	SOL	1 minute	154.48	154.48	154.48	154.48	NaN	NaN
2025-11-04 17:22:00+00	ETH	1 minute	3385.89	3385.89	3385.89	3385.89	NaN	NaN
2025-11-04 17:22:00+00	BNB	1 minute	916.13	916.13	916.13	916.13	NaN	NaN
2025-11-04 17:22:00+00	BTC	1 minute	101040	101040	101040	101040	NaN	NaN
2025-11-04 17:23:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	NaN	NaN
2025-11-04 17:23:00+00	ETH	1 minute	3395.12	3395.12	3395.12	3395.12	NaN	NaN
2025-11-04 17:23:00+00	BNB	1 minute	921.22	921.22	921.22	921.22	NaN	NaN
2025-11-04 17:23:00+00	BTC	1 minute	101293	101293	101293	101293	NaN	NaN
2025-11-04 17:25:00+00	SOL	1 minute	155.42	155.42	155.42	155.42	NaN	NaN
2025-11-04 17:25:00+00	ETH	1 minute	3400.21	3400.21	3400.21	3400.21	NaN	NaN
2025-11-04 17:25:00+00	BNB	1 minute	925.48	925.48	925.48	925.48	NaN	NaN
2025-11-04 17:25:00+00	BTC	1 minute	101387	101387	101387	101387	NaN	NaN
2025-11-04 17:26:00+00	SOL	1 minute	155.75	155.75	155.75	155.75	NaN	NaN
2025-11-04 17:26:00+00	ETH	1 minute	3392.6	3392.6	3392.6	3392.6	NaN	NaN
2025-11-04 17:26:00+00	BTC	1 minute	101174	101174	101174	101174	NaN	NaN
2025-11-04 17:26:00+00	BNB	1 minute	926.81	926.81	926.81	926.81	NaN	NaN
2025-11-04 17:28:00+00	SOL	1 minute	155.99	155.99	155.99	155.99	NaN	NaN
2025-11-04 17:28:00+00	BTC	1 minute	101314	101314	101314	101314	NaN	NaN
2025-11-04 17:28:00+00	BNB	1 minute	927.28	927.28	927.28	927.28	NaN	NaN
2025-11-04 17:28:00+00	ETH	1 minute	3392.61	3392.61	3392.61	3392.61	NaN	NaN
2025-11-04 17:29:00+00	BTC	1 minute	101340	101340	101340	101340	NaN	NaN
2025-11-04 17:29:00+00	SOL	1 minute	156.14	156.14	156.14	156.14	NaN	NaN
2025-11-04 17:29:00+00	BNB	1 minute	926.88	926.88	926.88	926.88	NaN	NaN
2025-11-04 17:29:00+00	ETH	1 minute	3390.86	3390.86	3390.86	3390.86	NaN	NaN
2025-11-04 17:30:00+00	BTC	1 minute	101320	101320	101320	101320	NaN	NaN
2025-11-04 17:31:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	NaN	NaN
2025-11-04 17:30:00+00	BNB	1 minute	924.82	924.82	924.82	924.82	NaN	NaN
2025-11-04 17:30:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	NaN	NaN
2025-11-04 17:31:00+00	ETH	1 minute	3386.08	3386.08	3386.08	3386.08	NaN	NaN
2025-11-04 17:31:00+00	BTC	1 minute	101320	101320	101320	101320	NaN	NaN
2025-11-04 17:31:00+00	BNB	1 minute	924.82	924.82	924.8200000000002	924.82	NaN	NaN
2025-11-04 17:30:00+00	SOL	1 minute	156.13	156.13	156.13	156.13	NaN	NaN
2025-11-04 17:32:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	NaN	NaN
2025-11-04 17:32:00+00	ETH	1 minute	3395.82	3395.82	3395.82	3395.82	NaN	NaN
2025-11-04 17:32:00+00	BTC	1 minute	101443	101443	101443	101443	NaN	NaN
2025-11-04 17:32:00+00	BNB	1 minute	928.28	928.28	928.28	928.28	NaN	NaN
2025-11-04 17:34:00+00	ETH	1 minute	3400.15	3400.15	3400.15	3400.15	NaN	NaN
2025-11-04 17:34:00+00	BNB	1 minute	932.48	932.48	932.48	932.48	NaN	NaN
2025-11-04 17:34:00+00	SOL	1 minute	156.84	156.84	156.84	156.84	NaN	NaN
2025-11-04 17:34:00+00	BTC	1 minute	101444	101444	101444	101444	NaN	NaN
2025-11-04 17:35:00+00	ETH	1 minute	3402.85	3402.85	3402.85	3402.85	NaN	NaN
2025-11-04 17:35:00+00	BTC	1 minute	101497	101497	101497	101497	NaN	NaN
2025-11-04 17:35:00+00	BNB	1 minute	932.56	932.56	932.56	932.56	NaN	NaN
2025-11-04 17:35:00+00	SOL	1 minute	156.92	156.92	156.92	156.92	NaN	NaN
2025-11-04 17:37:00+00	ETH	1 minute	3406.56	3406.56	3406.56	3406.56	NaN	NaN
2025-11-04 17:37:00+00	BNB	1 minute	934.04	934.04	934.04	934.04	NaN	NaN
2025-11-04 17:37:00+00	BTC	1 minute	101700	101700	101700	101700	NaN	NaN
2025-11-04 17:37:00+00	SOL	1 minute	157.01	157.01	157.01	157.01	NaN	NaN
2025-11-04 17:38:00+00	BTC	1 minute	101797	101797	101797	101797	NaN	NaN
2025-11-04 17:38:00+00	BNB	1 minute	935.33	935.33	935.33	935.33	NaN	NaN
2025-11-04 17:38:00+00	ETH	1 minute	3413.64	3413.64	3413.64	3413.64	NaN	NaN
2025-11-04 17:38:00+00	SOL	1 minute	157.26	157.26	157.26	157.26	NaN	NaN
2025-11-04 17:40:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	NaN	NaN
2025-11-04 17:39:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	NaN	NaN
2025-11-04 17:39:00+00	BTC	1 minute	101728	101728	101728	101728	NaN	NaN
2025-11-04 17:40:00+00	BTC	1 minute	101728	101728	101728	101728	NaN	NaN
2025-11-04 17:40:00+00	SOL	1 minute	157.41	157.41	157.41	157.41	NaN	NaN
2025-11-04 17:40:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	NaN	NaN
2025-11-04 17:39:00+00	BNB	1 minute	935.05	935.05	935.05	935.05	NaN	NaN
2025-11-04 17:39:00+00	ETH	1 minute	3411.59	3411.59	3411.59	3411.59	NaN	NaN
2025-11-04 17:41:00+00	BTC	1 minute	101608	101608	101608	101608	NaN	NaN
2025-11-04 17:41:00+00	SOL	1 minute	157.3	157.3	157.3	157.3	NaN	NaN
2025-11-04 17:41:00+00	ETH	1 minute	3404.1	3404.1	3404.1	3404.1	NaN	NaN
2025-11-04 17:41:00+00	BNB	1 minute	933.38	933.38	933.38	933.38	NaN	NaN
2025-11-04 17:42:00+00	BTC	1 minute	101468	101468	101468	101468	NaN	NaN
2025-11-04 17:43:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	NaN	NaN
2025-11-04 17:42:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	NaN	NaN
2025-11-04 17:42:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	NaN	NaN
2025-11-04 17:42:00+00	ETH	1 minute	3396.64	3396.64	3396.64	3396.64	NaN	NaN
2025-11-04 17:43:00+00	BTC	1 minute	101468	101468	101468	101468	NaN	NaN
2025-11-04 17:43:00+00	SOL	1 minute	157.12	157.12	157.12	157.12	NaN	NaN
2025-11-04 17:43:00+00	BNB	1 minute	931.59	931.59	931.59	931.59	NaN	NaN
2025-11-04 17:44:00+00	BTC	1 minute	101334	101334	101334	101334	NaN	NaN
2025-11-04 17:44:00+00	SOL	1 minute	156.97	156.97	156.97	156.97	NaN	NaN
2025-11-04 17:44:00+00	BNB	1 minute	930.64	930.64	930.64	930.64	NaN	NaN
2025-11-04 17:44:00+00	ETH	1 minute	3390.17	3390.17	3390.17	3390.17	NaN	NaN
2025-11-04 17:45:00+00	BTC	1 minute	101341	101341	101341	101341	NaN	NaN
2025-11-04 17:46:00+00	BTC	1 minute	101341	101341	101341	101341	NaN	NaN
2025-11-04 17:46:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	NaN	NaN
2025-11-04 17:45:00+00	ETH	1 minute	3387.51	3387.51	3387.51	3387.51	NaN	NaN
2025-11-04 17:45:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	NaN	NaN
2025-11-04 17:46:00+00	SOL	1 minute	156.87	156.87	156.87	156.87	NaN	NaN
2025-11-04 17:45:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	NaN	NaN
2025-11-04 17:46:00+00	BNB	1 minute	928.5	928.5	928.5	928.5	NaN	NaN
2025-11-04 17:47:00+00	ETH	1 minute	3388.28	3388.28	3388.28	3388.28	NaN	NaN
2025-11-04 17:47:00+00	BNB	1 minute	929.21	929.21	929.21	929.21	NaN	NaN
2025-11-04 17:47:00+00	BTC	1 minute	101374	101374	101374	101374	NaN	NaN
2025-11-04 17:47:00+00	SOL	1 minute	156.76	156.76	156.76	156.76	NaN	NaN
2025-11-04 17:48:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	NaN	NaN
2025-11-04 17:48:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	NaN	NaN
2025-11-04 17:49:00+00	BTC	1 minute	101330	101330	101330	101330	NaN	NaN
2025-11-04 17:48:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	NaN	NaN
2025-11-04 17:49:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	NaN	NaN
2025-11-04 17:49:00+00	ETH	1 minute	3387.79	3387.79	3387.79	3387.79	NaN	NaN
2025-11-04 17:49:00+00	SOL	1 minute	156.7	156.7	156.7	156.7	NaN	NaN
2025-11-04 17:48:00+00	BTC	1 minute	101330	101330	101330	101330	NaN	NaN
2025-11-04 17:50:00+00	SOL	1 minute	156.52	156.52	156.52	156.52	NaN	NaN
2025-11-04 17:50:00+00	ETH	1 minute	3382.93	3382.93	3382.93	3382.93	NaN	NaN
2025-11-04 17:50:00+00	BTC	1 minute	101221	101221	101221	101221	NaN	NaN
2025-11-04 17:50:00+00	BNB	1 minute	928.12	928.12	928.12	928.12	NaN	NaN
2025-11-04 17:51:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	NaN	NaN
2025-11-04 17:52:00+00	SOL	1 minute	156.64	156.64	156.64	156.64	NaN	NaN
2025-11-04 17:52:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	NaN	NaN
2025-11-04 17:51:00+00	BNB	1 minute	929.03	929.03	929.03	929.03	NaN	NaN
2025-11-04 17:52:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	NaN	NaN
2025-11-04 17:51:00+00	ETH	1 minute	3386.7	3386.7	3386.7	3386.7	NaN	NaN
2025-11-04 17:52:00+00	BTC	1 minute	101278	101278	101278	101278	NaN	NaN
2025-11-04 17:51:00+00	BTC	1 minute	101278	101278	101278	101278	NaN	NaN
2025-11-04 17:53:00+00	BTC	1 minute	101249	101249	101249	101249	NaN	NaN
2025-11-04 17:53:00+00	SOL	1 minute	156.54	156.54	156.54	156.54	NaN	NaN
2025-11-04 17:53:00+00	ETH	1 minute	3383.33	3383.33	3383.33	3383.33	NaN	NaN
2025-11-04 17:53:00+00	BNB	1 minute	928.63	928.63	928.63	928.63	NaN	NaN
2025-11-04 17:55:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	NaN	NaN
2025-11-04 17:54:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	NaN	NaN
2025-11-04 17:54:00+00	BNB	1 minute	928.44	928.44	928.44	928.44	NaN	NaN
2025-11-04 17:54:00+00	BTC	1 minute	101192	101192	101192	101192	NaN	NaN
2025-11-04 17:55:00+00	SOL	1 minute	156.56	156.56	156.56	156.56	NaN	NaN
2025-11-04 17:54:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	NaN	NaN
2025-11-04 17:55:00+00	BTC	1 minute	101192	101192	101192	101192	NaN	NaN
2025-11-04 17:55:00+00	ETH	1 minute	3381.24	3381.24	3381.24	3381.24	NaN	NaN
2025-11-04 17:56:00+00	BTC	1 minute	101110	101110	101110	101110	NaN	NaN
2025-11-04 17:56:00+00	SOL	1 minute	156.44	156.44	156.44	156.44	NaN	NaN
2025-11-04 17:56:00+00	ETH	1 minute	3371.4	3371.4	3371.4	3371.4	NaN	NaN
2025-11-04 17:56:00+00	BNB	1 minute	927.14	927.14	927.14	927.14	NaN	NaN
2025-11-04 17:58:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	NaN	NaN
2025-11-04 17:57:00+00	SOL	1 minute	156.32	156.32	156.32	156.32	NaN	NaN
2025-11-04 17:58:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	NaN	NaN
2025-11-04 17:57:00+00	BTC	1 minute	101078	101078	101078	101078	NaN	NaN
2025-11-04 17:57:00+00	ETH	1 minute	3367.83	3367.83	3367.83	3367.83	NaN	NaN
2025-11-04 17:58:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	NaN	NaN
2025-11-04 17:57:00+00	BNB	1 minute	925.46	925.46	925.46	925.46	NaN	NaN
2025-11-04 17:58:00+00	BTC	1 minute	101078	101078	101078	101078	NaN	NaN
2025-11-04 17:59:00+00	BTC	1 minute	101097	101097	101097	101097	NaN	NaN
2025-11-04 18:00:00+00	BTC	1 minute	101104.5	101104.5	101099.3076923077	101098.11111111111	NaN	NaN
2025-11-04 18:00:00+00	BNB	1 minute	925.895	925.895	925.3930769230769	925.2774074074073	NaN	NaN
2025-11-04 17:59:00+00	ETH	1 minute	3367.8	3367.8	3367.8	3367.8	NaN	NaN
2025-11-04 17:59:00+00	SOL	1 minute	156.18	156.18	156.18	156.18	NaN	NaN
2025-11-04 18:00:00+00	ETH	1 minute	3370.395	3370.395	3368.598461538462	3368.1844444444446	NaN	NaN
2025-11-04 18:00:00+00	SOL	1 minute	156.22500000000002	156.22500000000002	156.19384615384615	156.18666666666667	NaN	NaN
2025-11-04 17:59:00+00	BNB	1 minute	925.17	925.17	925.17	925.17	NaN	NaN
2025-11-04 18:01:00+00	BTC	1 minute	101112	101112	101112	101112	NaN	NaN
2025-11-04 18:01:00+00	BNB	1 minute	926.62	926.62	926.62	926.62	NaN	NaN
2025-11-04 18:01:00+00	ETH	1 minute	3372.99	3372.99	3372.99	3372.99	NaN	NaN
2025-11-04 18:01:00+00	SOL	1 minute	156.27	156.27	156.27	156.27	NaN	NaN
2025-11-04 18:02:00+00	SOL	1 minute	156.2	156.2	156.2	156.2	NaN	NaN
2025-11-04 18:02:00+00	BTC	1 minute	100966	100966	100966	100966	NaN	NaN
2025-11-04 18:02:00+00	BNB	1 minute	925.69	925.69	925.69	925.69	NaN	NaN
2025-11-04 18:02:00+00	ETH	1 minute	3368.87	3368.87	3368.87	3368.87	NaN	NaN
2025-11-04 18:04:00+00	SOL	1 minute	156.04	156.04	156.04	156.04	NaN	NaN
2025-11-04 18:04:00+00	BTC	1 minute	100951	100951	100951	100951	NaN	NaN
2025-11-04 18:04:00+00	ETH	1 minute	3366.88	3366.88	3366.88	3366.88	NaN	NaN
2025-11-04 18:04:00+00	BNB	1 minute	924.4	924.4	924.4	924.4	NaN	NaN
2025-11-04 18:05:00+00	BTC	1 minute	100854	100854	100854	100854	NaN	NaN
2025-11-04 18:05:00+00	SOL	1 minute	155.66	155.66	155.66	155.66	NaN	NaN
2025-11-04 18:05:00+00	ETH	1 minute	3359.13	3359.13	3359.13	3359.13	NaN	NaN
2025-11-04 18:05:00+00	BNB	1 minute	922.91	922.91	922.91	922.91	NaN	NaN
2025-11-04 18:07:00+00	ETH	1 minute	3351.7	3351.7	3351.7	3351.7	NaN	NaN
2025-11-04 18:07:00+00	BTC	1 minute	100844	100844	100844	100844	NaN	NaN
2025-11-04 18:07:00+00	SOL	1 minute	155.61	155.61	155.61	155.61	NaN	NaN
2025-11-04 18:07:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	NaN	NaN
2025-11-04 18:08:00+00	SOL	1 minute	155.6	155.6	155.6	155.6	NaN	NaN
2025-11-04 18:08:00+00	ETH	1 minute	3354.29	3354.29	3354.29	3354.29	NaN	NaN
2025-11-04 18:08:00+00	BTC	1 minute	100863	100863	100863	100863	NaN	NaN
2025-11-04 18:08:00+00	BNB	1 minute	923.79	923.79	923.79	923.79	NaN	NaN
2025-11-04 18:10:00+00	BTC	1 minute	100782	100782	100782	100782	NaN	NaN
2025-11-04 18:10:00+00	BNB	1 minute	923.29	923.29	923.29	923.29	NaN	NaN
2025-11-04 18:10:00+00	SOL	1 minute	155.49	155.49	155.49	155.49	NaN	NaN
2025-11-04 18:10:00+00	ETH	1 minute	3353.91	3353.91	3353.91	3353.91	NaN	NaN
2025-11-04 18:11:00+00	SOL	1 minute	155.46	155.46	155.46	155.46	NaN	NaN
2025-11-04 18:11:00+00	BTC	1 minute	100980	100980	100980	100980	NaN	NaN
2025-11-04 18:11:00+00	ETH	1 minute	3361.35	3361.35	3361.35	3361.35	NaN	NaN
2025-11-04 18:11:00+00	BNB	1 minute	924.54	924.54	924.54	924.54	NaN	NaN
2025-11-04 18:13:00+00	BNB	1 minute	923.41	923.41	923.41	923.41	NaN	NaN
2025-11-04 18:13:00+00	SOL	1 minute	155.35	155.35	155.35	155.35	NaN	NaN
2025-11-04 18:13:00+00	ETH	1 minute	3357.66	3357.66	3357.66	3357.66	NaN	NaN
2025-11-04 18:13:00+00	BTC	1 minute	100921	100921	100921	100921	NaN	NaN
2025-11-04 18:14:00+00	ETH	1 minute	3355.43	3355.43	3355.43	3355.43	NaN	NaN
2025-11-04 18:14:00+00	BTC	1 minute	100885	100885	100885	100885	NaN	NaN
2025-11-04 18:14:00+00	SOL	1 minute	155.08	155.08	155.08	155.08	NaN	NaN
2025-11-04 18:14:00+00	BNB	1 minute	922.7	922.7	922.7	922.7	NaN	NaN
2025-11-04 18:16:00+00	SOL	1 minute	155.01	155.01	155.01	155.01	NaN	NaN
2025-11-04 18:16:00+00	BNB	1 minute	922.4	922.4	922.4	922.4	NaN	NaN
2025-11-04 18:16:00+00	ETH	1 minute	3354.19	3354.19	3354.19	3354.19	NaN	NaN
2025-11-04 18:16:00+00	BTC	1 minute	100866	100866	100866	100866	NaN	NaN
2025-11-04 18:17:00+00	SOL	1 minute	154.9	154.9	154.9	154.9	NaN	NaN
2025-11-04 18:17:00+00	BNB	1 minute	922.73	922.73	922.73	922.73	NaN	NaN
2025-11-04 18:17:00+00	BTC	1 minute	100775	100775	100775	100775	NaN	NaN
2025-11-04 18:17:00+00	ETH	1 minute	3349.73	3349.73	3349.73	3349.73	NaN	NaN
\.


--
-- Data for Name: indicators; Type: TABLE DATA; Schema: public; Owner: crypto
--

COPY public.indicators (ts, symbol, "window", sma20, sma50, ema12, ema26, rsi14, vol1h) FROM stdin;
\.


--
-- Data for Name: ohlcv; Type: TABLE DATA; Schema: public; Owner: crypto
--

COPY public.ohlcv (ts, symbol, "window", open, high, low, close, volume, ticks) FROM stdin;
\.


--
-- Name: chunk_column_stats_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_column_stats_id_seq', 1, false);


--
-- Name: chunk_constraint_name; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_constraint_name', 1, false);


--
-- Name: chunk_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_id_seq', 2, true);


--
-- Name: continuous_agg_migrate_plan_step_step_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.continuous_agg_migrate_plan_step_step_id_seq', 1, false);


--
-- Name: dimension_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.dimension_id_seq', 2, true);


--
-- Name: dimension_slice_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.dimension_slice_id_seq', 2, true);


--
-- Name: hypertable_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_catalog.hypertable_id_seq', 4, true);


--
-- Name: bgw_job_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_config; Owner: crypto
--

SELECT pg_catalog.setval('_timescaledb_config.bgw_job_id_seq', 1003, true);


--
-- Name: _hyper_1_1_chunk_idx_ohlcv_sym_ts; Type: INDEX; Schema: _timescaledb_internal; Owner: crypto
--

CREATE INDEX _hyper_1_1_chunk_idx_ohlcv_sym_ts ON _timescaledb_internal._hyper_1_1_chunk USING btree (symbol, ts DESC);


--
-- Name: _hyper_1_1_chunk_ohlcv_ts_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: crypto
--

CREATE INDEX _hyper_1_1_chunk_ohlcv_ts_idx ON _timescaledb_internal._hyper_1_1_chunk USING btree (ts DESC);


--
-- Name: _hyper_2_2_chunk_indicators_ts_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: crypto
--

CREATE INDEX _hyper_2_2_chunk_indicators_ts_idx ON _timescaledb_internal._hyper_2_2_chunk USING btree (ts DESC);


--
-- Name: _hyper_2_2_chunk_ux_indicators; Type: INDEX; Schema: _timescaledb_internal; Owner: crypto
--

CREATE UNIQUE INDEX _hyper_2_2_chunk_ux_indicators ON _timescaledb_internal._hyper_2_2_chunk USING btree (symbol, "window", ts);


--
-- Name: idx_ohlcv_sym_ts; Type: INDEX; Schema: public; Owner: crypto
--

CREATE INDEX idx_ohlcv_sym_ts ON public.ohlcv USING btree (symbol, ts DESC);


--
-- Name: indicators_ts_idx; Type: INDEX; Schema: public; Owner: crypto
--

CREATE INDEX indicators_ts_idx ON public.indicators USING btree (ts DESC);


--
-- Name: ohlcv_ts_idx; Type: INDEX; Schema: public; Owner: crypto
--

CREATE INDEX ohlcv_ts_idx ON public.ohlcv USING btree (ts DESC);


--
-- Name: ux_indicators; Type: INDEX; Schema: public; Owner: crypto
--

CREATE UNIQUE INDEX ux_indicators ON public.indicators USING btree (symbol, "window", ts);


--
-- Name: _compressed_hypertable_3 ts_insert_blocker; Type: TRIGGER; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TRIGGER ts_insert_blocker BEFORE INSERT ON _timescaledb_internal._compressed_hypertable_3 FOR EACH ROW EXECUTE FUNCTION _timescaledb_functions.insert_blocker();


--
-- Name: _compressed_hypertable_4 ts_insert_blocker; Type: TRIGGER; Schema: _timescaledb_internal; Owner: crypto
--

CREATE TRIGGER ts_insert_blocker BEFORE INSERT ON _timescaledb_internal._compressed_hypertable_4 FOR EACH ROW EXECUTE FUNCTION _timescaledb_functions.insert_blocker();


--
-- Name: indicators ts_insert_blocker; Type: TRIGGER; Schema: public; Owner: crypto
--

CREATE TRIGGER ts_insert_blocker BEFORE INSERT ON public.indicators FOR EACH ROW EXECUTE FUNCTION _timescaledb_functions.insert_blocker();


--
-- Name: ohlcv ts_insert_blocker; Type: TRIGGER; Schema: public; Owner: crypto
--

CREATE TRIGGER ts_insert_blocker BEFORE INSERT ON public.ohlcv FOR EACH ROW EXECUTE FUNCTION _timescaledb_functions.insert_blocker();


--
-- PostgreSQL database dump complete
--
