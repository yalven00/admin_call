--
-- Name: ast_bool_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.ast_bool_values AS ENUM (
    '0',
    '1',
    'off',
    'on',
    'false',
    'true',
    'no',
    'yes'
);


ALTER TYPE asterisk.ast_bool_values OWNER TO dls_user;

--
-- Name: iax_encryption_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.iax_encryption_values AS ENUM (
    'yes',
    'no',
    'aes128'
);


ALTER TYPE asterisk.iax_encryption_values OWNER TO dls_user;

--
-- Name: iax_requirecalltoken_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.iax_requirecalltoken_values AS ENUM (
    'yes',
    'no',
    'auto'
);


ALTER TYPE asterisk.iax_requirecalltoken_values OWNER TO dls_user;

--
-- Name: iax_transfer_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.iax_transfer_values AS ENUM (
    'yes',
    'no',
    'mediaonly'
);


ALTER TYPE asterisk.iax_transfer_values OWNER TO dls_user;

--
-- Name: moh_mode_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.moh_mode_values AS ENUM (
    'custom',
    'files',
    'mp3nb',
    'quietmp3nb',
    'quietmp3',
    'playlist'
);


ALTER TYPE asterisk.moh_mode_values OWNER TO dls_user;

--
-- Name: pjsip_100rel_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_100rel_values AS ENUM (
    'no',
    'required',
    'yes'
);


ALTER TYPE asterisk.pjsip_100rel_values OWNER TO dls_user;

--
-- Name: pjsip_auth_type_values_v2; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_auth_type_values_v2 AS ENUM (
    'md5',
    'userpass',
    'google_oauth'
);


ALTER TYPE asterisk.pjsip_auth_type_values_v2 OWNER TO dls_user;

--
-- Name: pjsip_cid_privacy_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_cid_privacy_values AS ENUM (
    'allowed_not_screened',
    'allowed_passed_screened',
    'allowed_failed_screened',
    'allowed',
    'prohib_not_screened',
    'prohib_passed_screened',
    'prohib_failed_screened',
    'prohib',
    'unavailable'
);


ALTER TYPE asterisk.pjsip_cid_privacy_values OWNER TO dls_user;

--
-- Name: pjsip_connected_line_method_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_connected_line_method_values AS ENUM (
    'invite',
    'reinvite',
    'update'
);


ALTER TYPE asterisk.pjsip_connected_line_method_values OWNER TO dls_user;

--
-- Name: pjsip_direct_media_glare_mitigation_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_direct_media_glare_mitigation_values AS ENUM (
    'none',
    'outgoing',
    'incoming'
);


ALTER TYPE asterisk.pjsip_direct_media_glare_mitigation_values OWNER TO dls_user;

--
-- Name: pjsip_dtls_setup_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_dtls_setup_values AS ENUM (
    'active',
    'passive',
    'actpass'
);


ALTER TYPE asterisk.pjsip_dtls_setup_values OWNER TO dls_user;

--
-- Name: pjsip_dtmf_mode_values_v3; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_dtmf_mode_values_v3 AS ENUM (
    'rfc4733',
    'inband',
    'info',
    'auto',
    'auto_info'
);


ALTER TYPE asterisk.pjsip_dtmf_mode_values_v3 OWNER TO dls_user;

--
-- Name: pjsip_incoming_call_offer_pref_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_incoming_call_offer_pref_values AS ENUM (
    'local',
    'local_first',
    'remote',
    'remote_first'
);


ALTER TYPE asterisk.pjsip_incoming_call_offer_pref_values OWNER TO dls_user;

--
-- Name: pjsip_media_encryption_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_media_encryption_values AS ENUM (
    'no',
    'sdes',
    'dtls'
);


ALTER TYPE asterisk.pjsip_media_encryption_values OWNER TO dls_user;

--
-- Name: pjsip_outgoing_call_offer_pref_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_outgoing_call_offer_pref_values AS ENUM (
    'local',
    'local_merge',
    'local_first',
    'remote',
    'remote_merge',
    'remote_first'
);


ALTER TYPE asterisk.pjsip_outgoing_call_offer_pref_values OWNER TO dls_user;

--
-- Name: pjsip_redirect_method_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_redirect_method_values AS ENUM (
    'user',
    'uri_core',
    'uri_pjsip'
);


ALTER TYPE asterisk.pjsip_redirect_method_values OWNER TO dls_user;

--
-- Name: pjsip_t38udptl_ec_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_t38udptl_ec_values AS ENUM (
    'none',
    'fec',
    'redundancy'
);


ALTER TYPE asterisk.pjsip_t38udptl_ec_values OWNER TO dls_user;

--
-- Name: pjsip_taskprocessor_overload_trigger_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_taskprocessor_overload_trigger_values AS ENUM (
    'none',
    'global',
    'pjsip_only'
);


ALTER TYPE asterisk.pjsip_taskprocessor_overload_trigger_values OWNER TO dls_user;

--
-- Name: pjsip_timer_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_timer_values AS ENUM (
    'forced',
    'no',
    'required',
    'yes'
);


ALTER TYPE asterisk.pjsip_timer_values OWNER TO dls_user;

--
-- Name: pjsip_transport_method_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_transport_method_values AS ENUM (
    'default',
    'unspecified',
    'tlsv1',
    'sslv2',
    'sslv3',
    'sslv23'
);


ALTER TYPE asterisk.pjsip_transport_method_values OWNER TO dls_user;

--
-- Name: pjsip_transport_protocol_values_v2; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.pjsip_transport_protocol_values_v2 AS ENUM (
    'udp',
    'tcp',
    'tls',
    'ws',
    'wss',
    'flow'
);


ALTER TYPE asterisk.pjsip_transport_protocol_values_v2 OWNER TO dls_user;

--
-- Name: queue_autopause_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.queue_autopause_values AS ENUM (
    'yes',
    'no',
    'all'
);


ALTER TYPE asterisk.queue_autopause_values OWNER TO dls_user;

--
-- Name: queue_strategy_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.queue_strategy_values AS ENUM (
    'ringall',
    'leastrecent',
    'fewestcalls',
    'random',
    'rrmemory',
    'linear',
    'wrandom',
    'rrordered'
);


ALTER TYPE asterisk.queue_strategy_values OWNER TO dls_user;

--
-- Name: sha_hash_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sha_hash_values AS ENUM (
    'SHA-1',
    'SHA-256'
);


ALTER TYPE asterisk.sha_hash_values OWNER TO dls_user;

--
-- Name: sip_callingpres_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_callingpres_values AS ENUM (
    'allowed_not_screened',
    'allowed_passed_screen',
    'allowed_failed_screen',
    'allowed',
    'prohib_not_screened',
    'prohib_passed_screen',
    'prohib_failed_screen',
    'prohib'
);


ALTER TYPE asterisk.sip_callingpres_values OWNER TO dls_user;

--
-- Name: sip_directmedia_values_v2; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_directmedia_values_v2 AS ENUM (
    'yes',
    'no',
    'nonat',
    'update',
    'outgoing'
);


ALTER TYPE asterisk.sip_directmedia_values_v2 OWNER TO dls_user;

--
-- Name: sip_dtmfmode_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_dtmfmode_values AS ENUM (
    'rfc2833',
    'info',
    'shortinfo',
    'inband',
    'auto'
);


ALTER TYPE asterisk.sip_dtmfmode_values OWNER TO dls_user;

--
-- Name: sip_progressinband_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_progressinband_values AS ENUM (
    'yes',
    'no',
    'never'
);


ALTER TYPE asterisk.sip_progressinband_values OWNER TO dls_user;

--
-- Name: sip_session_refresher_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_session_refresher_values AS ENUM (
    'uac',
    'uas'
);


ALTER TYPE asterisk.sip_session_refresher_values OWNER TO dls_user;

--
-- Name: sip_session_timers_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_session_timers_values AS ENUM (
    'accept',
    'refuse',
    'originate'
);


ALTER TYPE asterisk.sip_session_timers_values OWNER TO dls_user;

--
-- Name: sip_transport_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.sip_transport_values AS ENUM (
    'udp',
    'tcp',
    'tls',
    'ws',
    'wss',
    'udp,tcp',
    'tcp,udp'
);


ALTER TYPE asterisk.sip_transport_values OWNER TO dls_user;

--
-- Name: type_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.type_values AS ENUM (
    'friend',
    'user',
    'peer'
);


ALTER TYPE asterisk.type_values OWNER TO dls_user;

--
-- Name: yes_no_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.yes_no_values AS ENUM (
    'yes',
    'no'
);


ALTER TYPE asterisk.yes_no_values OWNER TO dls_user;

--
-- Name: yesno_values; Type: TYPE; Schema: asterisk; Owner: dls_user
--

CREATE TYPE asterisk.yesno_values AS ENUM (
    'yes',
    'no'
);


ALTER TYPE asterisk.yesno_values OWNER TO dls_user;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: extensions; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.extensions (
    id bigint NOT NULL,
    context character varying(40) NOT NULL,
    exten character varying(40) NOT NULL,
    priority integer NOT NULL,
    app character varying(40) NOT NULL,
    appdata character varying(256) NOT NULL
);


ALTER TABLE asterisk.extensions OWNER TO dls_user;

--
-- Name: extensions_id_seq; Type: SEQUENCE; Schema: asterisk; Owner: dls_user
--

CREATE SEQUENCE asterisk.extensions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE asterisk.extensions_id_seq OWNER TO dls_user;

--
-- Name: extensions_id_seq; Type: SEQUENCE OWNED BY; Schema: asterisk; Owner: dls_user
--

ALTER SEQUENCE asterisk.extensions_id_seq OWNED BY asterisk.extensions.id;


--
-- Name: iaxfriends; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.iaxfriends (
    id integer NOT NULL,
    name character varying(40) NOT NULL,
    type asterisk.type_values,
    username character varying(40),
    mailbox character varying(40),
    secret character varying(40),
    dbsecret character varying(40),
    context character varying(40),
    regcontext character varying(40),
    host character varying(40),
    ipaddr character varying(40),
    port integer,
    defaultip character varying(20),
    sourceaddress character varying(20),
    mask character varying(20),
    regexten character varying(40),
    regseconds integer,
    accountcode character varying(80),
    mohinterpret character varying(20),
    mohsuggest character varying(20),
    inkeys character varying(40),
    outkeys character varying(40),
    language character varying(10),
    callerid character varying(100),
    cid_number character varying(40),
    sendani asterisk.yes_no_values,
    fullname character varying(40),
    trunk asterisk.yes_no_values,
    auth character varying(20),
    maxauthreq integer,
    requirecalltoken asterisk.iax_requirecalltoken_values,
    encryption asterisk.iax_encryption_values,
    transfer asterisk.iax_transfer_values,
    jitterbuffer asterisk.yes_no_values,
    forcejitterbuffer asterisk.yes_no_values,
    disallow character varying(200),
    allow character varying(200),
    codecpriority character varying(40),
    qualify character varying(10),
    qualifysmoothing asterisk.yes_no_values,
    qualifyfreqok character varying(10),
    qualifyfreqnotok character varying(10),
    timezone character varying(20),
    adsi asterisk.yes_no_values,
    amaflags character varying(20),
    setvar character varying(200)
);


ALTER TABLE asterisk.iaxfriends OWNER TO dls_user;

--
-- Name: iaxfriends_id_seq; Type: SEQUENCE; Schema: asterisk; Owner: dls_user
--

CREATE SEQUENCE asterisk.iaxfriends_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE asterisk.iaxfriends_id_seq OWNER TO dls_user;

--
-- Name: iaxfriends_id_seq; Type: SEQUENCE OWNED BY; Schema: asterisk; Owner: dls_user
--

ALTER SEQUENCE asterisk.iaxfriends_id_seq OWNED BY asterisk.iaxfriends.id;


--
-- Name: meetme; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.meetme (
    bookid integer NOT NULL,
    confno character varying(80) NOT NULL,
    starttime timestamp without time zone,
    endtime timestamp without time zone,
    pin character varying(20),
    adminpin character varying(20),
    opts character varying(20),
    adminopts character varying(20),
    recordingfilename character varying(80),
    recordingformat character varying(10),
    maxusers integer,
    members integer NOT NULL
);


ALTER TABLE asterisk.meetme OWNER TO dls_user;

--
-- Name: meetme_bookid_seq; Type: SEQUENCE; Schema: asterisk; Owner: dls_user
--

CREATE SEQUENCE asterisk.meetme_bookid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE asterisk.meetme_bookid_seq OWNER TO dls_user;

--
-- Name: meetme_bookid_seq; Type: SEQUENCE OWNED BY; Schema: asterisk; Owner: dls_user
--

ALTER SEQUENCE asterisk.meetme_bookid_seq OWNED BY asterisk.meetme.bookid;


--
-- Name: musiconhold; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.musiconhold (
    name character varying(80) NOT NULL,
    mode asterisk.moh_mode_values,
    directory character varying(255),
    application character varying(255),
    digit character varying(1),
    sort character varying(10),
    format character varying(10),
    stamp timestamp without time zone
);


ALTER TABLE asterisk.musiconhold OWNER TO dls_user;

--
-- Name: musiconhold_entry; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.musiconhold_entry (
    name character varying(80) NOT NULL,
    "position" integer NOT NULL,
    entry character varying(1024) NOT NULL
);


ALTER TABLE asterisk.musiconhold_entry OWNER TO dls_user;

--
-- Name: ps_aors; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_aors (
    id character varying(40) NOT NULL,
    contact character varying(255),
    default_expiration integer,
    mailboxes character varying(80),
    max_contacts integer,
    minimum_expiration integer,
    remove_existing asterisk.yesno_values,
    qualify_frequency integer,
    authenticate_qualify asterisk.yesno_values,
    maximum_expiration integer,
    outbound_proxy character varying(40),
    support_path asterisk.yesno_values,
    qualify_timeout double precision,
    voicemail_extension character varying(40),
    remove_unavailable asterisk.ast_bool_values
);


ALTER TABLE asterisk.ps_aors OWNER TO dls_user;

--
-- Name: ps_asterisk_publications; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_asterisk_publications (
    id character varying(40) NOT NULL,
    devicestate_publish character varying(40),
    mailboxstate_publish character varying(40),
    device_state asterisk.yesno_values,
    device_state_filter character varying(256),
    mailbox_state asterisk.yesno_values,
    mailbox_state_filter character varying(256)
);


ALTER TABLE asterisk.ps_asterisk_publications OWNER TO dls_user;

--
-- Name: ps_auths; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_auths (
    id character varying(40) NOT NULL,
    auth_type asterisk.pjsip_auth_type_values_v2,
    nonce_lifetime integer,
    md5_cred character varying(40),
    password character varying(80),
    realm character varying(40),
    username character varying(40),
    refresh_token character varying(255),
    oauth_clientid character varying(255),
    oauth_secret character varying(255)
);


ALTER TABLE asterisk.ps_auths OWNER TO dls_user;

--
-- Name: ps_contacts; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_contacts (
    id character varying(255) NOT NULL,
    uri character varying(511),
    expiration_time bigint,
    qualify_frequency integer,
    outbound_proxy character varying(40),
    path text,
    user_agent character varying(255),
    qualify_timeout double precision,
    reg_server character varying(255),
    authenticate_qualify asterisk.yesno_values,
    via_addr character varying(40),
    via_port integer,
    call_id character varying(255),
    endpoint character varying(40),
    prune_on_boot asterisk.yesno_values
);


ALTER TABLE asterisk.ps_contacts OWNER TO dls_user;

--
-- Name: ps_domain_aliases; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_domain_aliases (
    id character varying(40) NOT NULL,
    domain character varying(80)
);


ALTER TABLE asterisk.ps_domain_aliases OWNER TO dls_user;

--
-- Name: ps_endpoint_id_ips; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_endpoint_id_ips (
    id character varying(40) NOT NULL,
    endpoint character varying(40),
    match character varying(80),
    srv_lookups asterisk.yesno_values,
    match_header character varying(255)
);


ALTER TABLE asterisk.ps_endpoint_id_ips OWNER TO dls_user;

--
-- Name: ps_endpoints; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_endpoints (
    id character varying(40) NOT NULL,
    transport character varying(40),
    aors character varying(200),
    auth character varying(40),
    context character varying(40),
    disallow character varying(200),
    allow character varying(200),
    direct_media asterisk.yesno_values,
    connected_line_method asterisk.pjsip_connected_line_method_values,
    direct_media_method asterisk.pjsip_connected_line_method_values,
    direct_media_glare_mitigation asterisk.pjsip_direct_media_glare_mitigation_values,
    disable_direct_media_on_nat asterisk.yesno_values,
    dtmf_mode asterisk.pjsip_dtmf_mode_values_v3,
    external_media_address character varying(40),
    force_rport asterisk.yesno_values,
    ice_support asterisk.yesno_values,
    identify_by character varying(80),
    mailboxes character varying(40),
    moh_suggest character varying(40),
    outbound_auth character varying(40),
    outbound_proxy character varying(40),
    rewrite_contact asterisk.yesno_values,
    rtp_ipv6 asterisk.yesno_values,
    rtp_symmetric asterisk.yesno_values,
    send_diversion asterisk.yesno_values,
    send_pai asterisk.yesno_values,
    send_rpid asterisk.yesno_values,
    timers_min_se integer,
    timers asterisk.pjsip_timer_values,
    timers_sess_expires integer,
    callerid character varying(40),
    callerid_privacy asterisk.pjsip_cid_privacy_values,
    callerid_tag character varying(40),
    "100rel" asterisk.pjsip_100rel_values,
    aggregate_mwi asterisk.yesno_values,
    trust_id_inbound asterisk.yesno_values,
    trust_id_outbound asterisk.yesno_values,
    use_ptime asterisk.yesno_values,
    use_avpf asterisk.yesno_values,
    media_encryption asterisk.pjsip_media_encryption_values,
    inband_progress asterisk.yesno_values,
    call_group character varying(40),
    pickup_group character varying(40),
    named_call_group character varying(40),
    named_pickup_group character varying(40),
    device_state_busy_at integer,
    fax_detect asterisk.yesno_values,
    t38_udptl asterisk.yesno_values,
    t38_udptl_ec asterisk.pjsip_t38udptl_ec_values,
    t38_udptl_maxdatagram integer,
    t38_udptl_nat asterisk.yesno_values,
    t38_udptl_ipv6 asterisk.yesno_values,
    tone_zone character varying(40),
    language character varying(40),
    one_touch_recording asterisk.yesno_values,
    record_on_feature character varying(40),
    record_off_feature character varying(40),
    rtp_engine character varying(40),
    allow_transfer asterisk.yesno_values,
    allow_subscribe asterisk.yesno_values,
    sdp_owner character varying(40),
    sdp_session character varying(40),
    tos_audio character varying(10),
    tos_video character varying(10),
    sub_min_expiry integer,
    from_domain character varying(40),
    from_user character varying(40),
    mwi_from_user character varying(40),
    dtls_verify character varying(40),
    dtls_rekey character varying(40),
    dtls_cert_file character varying(200),
    dtls_private_key character varying(200),
    dtls_cipher character varying(200),
    dtls_ca_file character varying(200),
    dtls_ca_path character varying(200),
    dtls_setup asterisk.pjsip_dtls_setup_values,
    srtp_tag_32 asterisk.yesno_values,
    media_address character varying(40),
    redirect_method asterisk.pjsip_redirect_method_values,
    set_var text,
    cos_audio integer,
    cos_video integer,
    message_context character varying(40),
    force_avp asterisk.yesno_values,
    media_use_received_transport asterisk.yesno_values,
    accountcode character varying(80),
    user_eq_phone asterisk.yesno_values,
    moh_passthrough asterisk.yesno_values,
    media_encryption_optimistic asterisk.yesno_values,
    rpid_immediate asterisk.yesno_values,
    g726_non_standard asterisk.yesno_values,
    rtp_keepalive integer,
    rtp_timeout integer,
    rtp_timeout_hold integer,
    bind_rtp_to_media_address asterisk.yesno_values,
    voicemail_extension character varying(40),
    mwi_subscribe_replaces_unsolicited asterisk.ast_bool_values,
    deny character varying(95),
    permit character varying(95),
    acl character varying(40),
    contact_deny character varying(95),
    contact_permit character varying(95),
    contact_acl character varying(40),
    subscribe_context character varying(40),
    fax_detect_timeout integer,
    contact_user character varying(80),
    preferred_codec_only asterisk.yesno_values,
    asymmetric_rtp_codec asterisk.yesno_values,
    rtcp_mux asterisk.yesno_values,
    allow_overlap asterisk.yesno_values,
    refer_blind_progress asterisk.yesno_values,
    notify_early_inuse_ringing asterisk.yesno_values,
    max_audio_streams integer,
    max_video_streams integer,
    webrtc asterisk.yesno_values,
    dtls_fingerprint asterisk.sha_hash_values,
    incoming_mwi_mailbox character varying(40),
    bundle asterisk.yesno_values,
    dtls_auto_generate_cert asterisk.yesno_values,
    follow_early_media_fork asterisk.yesno_values,
    accept_multiple_sdp_answers asterisk.yesno_values,
    suppress_q850_reason_headers asterisk.yesno_values,
    trust_connected_line asterisk.ast_bool_values,
    send_connected_line asterisk.ast_bool_values,
    ignore_183_without_sdp asterisk.ast_bool_values,
    codec_prefs_incoming_offer character varying(128),
    codec_prefs_outgoing_offer character varying(128),
    codec_prefs_incoming_answer character varying(128),
    codec_prefs_outgoing_answer character varying(128),
    stir_shaken asterisk.ast_bool_values,
    send_history_info asterisk.ast_bool_values,
    allow_unauthenticated_options asterisk.ast_bool_values,
    t38_bind_udptl_to_media_address asterisk.ast_bool_values,
    geoloc_incoming_call_profile character varying(80),
    geoloc_outgoing_call_profile character varying(80),
    incoming_call_offer_pref asterisk.pjsip_incoming_call_offer_pref_values,
    outgoing_call_offer_pref asterisk.pjsip_outgoing_call_offer_pref_values,
    stir_shaken_profile character varying(80)
);


ALTER TABLE asterisk.ps_endpoints OWNER TO dls_user;

--
-- Name: ps_globals; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_globals (
    id character varying(40) NOT NULL,
    max_forwards integer,
    user_agent character varying(255),
    default_outbound_endpoint character varying(40),
    debug character varying(40),
    endpoint_identifier_order character varying(40),
    max_initial_qualify_time integer,
    default_from_user character varying(80),
    keep_alive_interval integer,
    regcontext character varying(80),
    contact_expiration_check_interval integer,
    default_voicemail_extension character varying(40),
    disable_multi_domain asterisk.yesno_values,
    unidentified_request_count integer,
    unidentified_request_period integer,
    unidentified_request_prune_interval integer,
    default_realm character varying(40),
    mwi_tps_queue_high integer,
    mwi_tps_queue_low integer,
    mwi_disable_initial_unsolicited asterisk.yesno_values,
    ignore_uri_user_options asterisk.yesno_values,
    use_callerid_contact asterisk.ast_bool_values,
    send_contact_status_on_update_registration asterisk.ast_bool_values,
    taskprocessor_overload_trigger asterisk.pjsip_taskprocessor_overload_trigger_values,
    norefersub asterisk.ast_bool_values,
    allow_sending_180_after_183 asterisk.ast_bool_values
);


ALTER TABLE asterisk.ps_globals OWNER TO dls_user;

--
-- Name: ps_inbound_publications; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_inbound_publications (
    id character varying(40) NOT NULL,
    endpoint character varying(40),
    "event_asterisk-devicestate" character varying(40),
    "event_asterisk-mwi" character varying(40)
);


ALTER TABLE asterisk.ps_inbound_publications OWNER TO dls_user;

--
-- Name: ps_outbound_publishes; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_outbound_publishes (
    id character varying(40) NOT NULL,
    expiration integer,
    outbound_auth character varying(40),
    outbound_proxy character varying(256),
    server_uri character varying(256),
    from_uri character varying(256),
    to_uri character varying(256),
    event character varying(40),
    max_auth_attempts integer,
    transport character varying(40),
    multi_user asterisk.yesno_values,
    "@body" character varying(40),
    "@context" character varying(256),
    "@exten" character varying(256)
);


ALTER TABLE asterisk.ps_outbound_publishes OWNER TO dls_user;

--
-- Name: ps_registrations; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_registrations (
    id character varying(40) NOT NULL,
    auth_rejection_permanent asterisk.yesno_values,
    client_uri character varying(255),
    contact_user character varying(40),
    expiration integer,
    max_retries integer,
    outbound_auth character varying(40),
    outbound_proxy character varying(40),
    retry_interval integer,
    forbidden_retry_interval integer,
    server_uri character varying(255),
    transport character varying(40),
    support_path asterisk.yesno_values,
    fatal_retry_interval integer,
    line asterisk.yesno_values,
    endpoint character varying(40),
    support_outbound asterisk.ast_bool_values,
    contact_header_params character varying(255),
    max_random_initial_delay integer
);


ALTER TABLE asterisk.ps_registrations OWNER TO dls_user;

--
-- Name: ps_resource_list; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_resource_list (
    id character varying(40) NOT NULL,
    list_item character varying(2048),
    event character varying(40),
    full_state asterisk.yesno_values,
    notification_batch_interval integer,
    resource_display_name asterisk.ast_bool_values
);


ALTER TABLE asterisk.ps_resource_list OWNER TO dls_user;

--
-- Name: ps_subscription_persistence; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_subscription_persistence (
    id character varying(40) NOT NULL,
    packet character varying(2048),
    src_name character varying(128),
    src_port integer,
    transport_key character varying(64),
    local_name character varying(128),
    local_port integer,
    cseq integer,
    tag character varying(128),
    endpoint character varying(40),
    expires integer,
    contact_uri character varying(256),
    prune_on_boot asterisk.yesno_values
);


ALTER TABLE asterisk.ps_subscription_persistence OWNER TO dls_user;

--
-- Name: ps_systems; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_systems (
    id character varying(40) NOT NULL,
    timer_t1 integer,
    timer_b integer,
    compact_headers asterisk.yesno_values,
    threadpool_initial_size integer,
    threadpool_auto_increment integer,
    threadpool_idle_timeout integer,
    threadpool_max_size integer,
    disable_tcp_switch asterisk.yesno_values,
    follow_early_media_fork asterisk.yesno_values,
    accept_multiple_sdp_answers asterisk.yesno_values,
    disable_rport asterisk.ast_bool_values
);


ALTER TABLE asterisk.ps_systems OWNER TO dls_user;

--
-- Name: ps_transports; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.ps_transports (
    id character varying(40) NOT NULL,
    async_operations integer,
    bind character varying(40),
    ca_list_file character varying(200),
    cert_file character varying(200),
    cipher character varying(200),
    domain character varying(40),
    external_media_address character varying(40),
    external_signaling_address character varying(40),
    external_signaling_port integer,
    method asterisk.pjsip_transport_method_values,
    local_net character varying(40),
    password character varying(40),
    priv_key_file character varying(200),
    protocol asterisk.pjsip_transport_protocol_values_v2,
    require_client_cert asterisk.yesno_values,
    verify_client asterisk.yesno_values,
    verify_server asterisk.yesno_values,
    tos character varying(10),
    cos integer,
    allow_reload asterisk.yesno_values,
    symmetric_transport asterisk.yesno_values,
    allow_wildcard_certs asterisk.yesno_values
);


ALTER TABLE asterisk.ps_transports OWNER TO dls_user;

--
-- Name: queue_members; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.queue_members (
    queue_name character varying(80) NOT NULL,
    interface character varying(80) NOT NULL,
    membername character varying(80),
    state_interface character varying(80),
    penalty integer,
    paused integer,
    uniqueid integer NOT NULL,
    wrapuptime integer,
    ringinuse asterisk.ast_bool_values
);


ALTER TABLE asterisk.queue_members OWNER TO dls_user;

--
-- Name: queue_rules; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.queue_rules (
    rule_name character varying(80) NOT NULL,
    "time" character varying(32) NOT NULL,
    min_penalty character varying(32) NOT NULL,
    max_penalty character varying(32) NOT NULL
);


ALTER TABLE asterisk.queue_rules OWNER TO dls_user;

--
-- Name: queues; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.queues (
    name character varying(128) NOT NULL,
    musiconhold character varying(128),
    announce character varying(128),
    context character varying(128),
    timeout integer,
    ringinuse asterisk.yesno_values,
    setinterfacevar asterisk.yesno_values,
    setqueuevar asterisk.yesno_values,
    setqueueentryvar asterisk.yesno_values,
    monitor_format character varying(8),
    membermacro character varying(512),
    membergosub character varying(512),
    queue_youarenext character varying(128),
    queue_thereare character varying(128),
    queue_callswaiting character varying(128),
    queue_quantity1 character varying(128),
    queue_quantity2 character varying(128),
    queue_holdtime character varying(128),
    queue_minutes character varying(128),
    queue_minute character varying(128),
    queue_seconds character varying(128),
    queue_thankyou character varying(128),
    queue_callerannounce character varying(128),
    queue_reporthold character varying(128),
    announce_frequency integer,
    announce_to_first_user asterisk.yesno_values,
    min_announce_frequency integer,
    announce_round_seconds integer,
    announce_holdtime character varying(128),
    announce_position character varying(128),
    announce_position_limit integer,
    periodic_announce character varying(50),
    periodic_announce_frequency integer,
    relative_periodic_announce asterisk.yesno_values,
    random_periodic_announce asterisk.yesno_values,
    retry integer,
    wrapuptime integer,
    penaltymemberslimit integer,
    autofill asterisk.yesno_values,
    monitor_type character varying(128),
    autopause asterisk.queue_autopause_values,
    autopausedelay integer,
    autopausebusy asterisk.yesno_values,
    autopauseunavail asterisk.yesno_values,
    maxlen integer,
    servicelevel integer,
    strategy asterisk.queue_strategy_values,
    joinempty character varying(128),
    leavewhenempty character varying(128),
    reportholdtime asterisk.yesno_values,
    memberdelay integer,
    weight integer,
    timeoutrestart asterisk.yesno_values,
    defaultrule character varying(128),
    timeoutpriority character varying(128)
);


ALTER TABLE asterisk.queues OWNER TO dls_user;

--
-- Name: sippeers; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.sippeers (
    id integer NOT NULL,
    name character varying(40) NOT NULL,
    ipaddr character varying(45),
    port integer,
    regseconds integer,
    defaultuser character varying(40),
    fullcontact character varying(80),
    regserver character varying(20),
    useragent character varying(255),
    lastms integer,
    host character varying(40),
    type asterisk.type_values,
    context character varying(40),
    permit character varying(95),
    deny character varying(95),
    secret character varying(40),
    md5secret character varying(40),
    remotesecret character varying(40),
    transport asterisk.sip_transport_values,
    dtmfmode asterisk.sip_dtmfmode_values,
    directmedia asterisk.sip_directmedia_values_v2,
    nat character varying(29),
    callgroup character varying(40),
    pickupgroup character varying(40),
    language character varying(40),
    disallow character varying(200),
    allow character varying(200),
    insecure character varying(40),
    trustrpid asterisk.yes_no_values,
    progressinband asterisk.sip_progressinband_values,
    promiscredir asterisk.yes_no_values,
    useclientcode asterisk.yes_no_values,
    accountcode character varying(80),
    setvar character varying(200),
    callerid character varying(40),
    amaflags character varying(40),
    callcounter asterisk.yes_no_values,
    busylevel integer,
    allowoverlap asterisk.yes_no_values,
    allowsubscribe asterisk.yes_no_values,
    videosupport asterisk.yes_no_values,
    maxcallbitrate integer,
    rfc2833compensate asterisk.yes_no_values,
    mailbox character varying(40),
    "session-timers" asterisk.sip_session_timers_values,
    "session-expires" integer,
    "session-minse" integer,
    "session-refresher" asterisk.sip_session_refresher_values,
    t38pt_usertpsource character varying(40),
    regexten character varying(40),
    fromdomain character varying(40),
    fromuser character varying(40),
    qualify character varying(40),
    defaultip character varying(45),
    rtptimeout integer,
    rtpholdtimeout integer,
    sendrpid asterisk.yes_no_values,
    outboundproxy character varying(40),
    callbackextension character varying(40),
    timert1 integer,
    timerb integer,
    qualifyfreq integer,
    constantssrc asterisk.yes_no_values,
    contactpermit character varying(95),
    contactdeny character varying(95),
    usereqphone asterisk.yes_no_values,
    textsupport asterisk.yes_no_values,
    faxdetect asterisk.yes_no_values,
    buggymwi asterisk.yes_no_values,
    auth character varying(40),
    fullname character varying(40),
    trunkname character varying(40),
    cid_number character varying(40),
    callingpres asterisk.sip_callingpres_values,
    mohinterpret character varying(40),
    mohsuggest character varying(40),
    parkinglot character varying(40),
    hasvoicemail asterisk.yes_no_values,
    subscribemwi asterisk.yes_no_values,
    vmexten character varying(40),
    autoframing asterisk.yes_no_values,
    rtpkeepalive integer,
    "call-limit" integer,
    g726nonstandard asterisk.yes_no_values,
    ignoresdpversion asterisk.yes_no_values,
    allowtransfer asterisk.yes_no_values,
    dynamic asterisk.yes_no_values,
    path character varying(256),
    supportpath asterisk.yes_no_values
);


ALTER TABLE asterisk.sippeers OWNER TO dls_user;

--
-- Name: sippeers_id_seq; Type: SEQUENCE; Schema: asterisk; Owner: dls_user
--

CREATE SEQUENCE asterisk.sippeers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE asterisk.sippeers_id_seq OWNER TO dls_user;

--
-- Name: sippeers_id_seq; Type: SEQUENCE OWNED BY; Schema: asterisk; Owner: dls_user
--

ALTER SEQUENCE asterisk.sippeers_id_seq OWNED BY asterisk.sippeers.id;


--
-- Name: voicemail; Type: TABLE; Schema: asterisk; Owner: dls_user
--

CREATE TABLE asterisk.voicemail (
    uniqueid integer NOT NULL,
    context character varying(80) NOT NULL,
    mailbox character varying(80) NOT NULL,
    password character varying(80) NOT NULL,
    fullname character varying(80),
    alias character varying(80),
    email character varying(80),
    pager character varying(80),
    attach asterisk.yes_no_values,
    attachfmt character varying(10),
    serveremail character varying(80),
    language character varying(20),
    tz character varying(30),
    deletevoicemail asterisk.yes_no_values,
    saycid asterisk.yes_no_values,
    sendvoicemail asterisk.yes_no_values,
    review asterisk.yes_no_values,
    tempgreetwarn asterisk.yes_no_values,
    operator asterisk.yes_no_values,
    envelope asterisk.yes_no_values,
    sayduration integer,
    forcename asterisk.yes_no_values,
    forcegreetings asterisk.yes_no_values,
    callback character varying(80),
    dialout character varying(80),
    exitcontext character varying(80),
    maxmsg integer,
    volgain numeric(5,2),
    imapuser character varying(80),
    imappassword character varying(80),
    imapserver character varying(80),
    imapport character varying(8),
    imapflags character varying(80),
    stamp timestamp without time zone
);


ALTER TABLE asterisk.voicemail OWNER TO dls_user;

--
-- Name: voicemail_uniqueid_seq; Type: SEQUENCE; Schema: asterisk; Owner: dls_user
--

CREATE SEQUENCE asterisk.voicemail_uniqueid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE asterisk.voicemail_uniqueid_seq OWNER TO dls_user;

--
-- Name: voicemail_uniqueid_seq; Type: SEQUENCE OWNED BY; Schema: asterisk; Owner: dls_user
--

ALTER SEQUENCE asterisk.voicemail_uniqueid_seq OWNED BY asterisk.voicemail.uniqueid;


--
-- Name: extensions id; Type: DEFAULT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.extensions ALTER COLUMN id SET DEFAULT nextval('asterisk.extensions_id_seq'::regclass);


--
-- Name: iaxfriends id; Type: DEFAULT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.iaxfriends ALTER COLUMN id SET DEFAULT nextval('asterisk.iaxfriends_id_seq'::regclass);


--
-- Name: meetme bookid; Type: DEFAULT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.meetme ALTER COLUMN bookid SET DEFAULT nextval('asterisk.meetme_bookid_seq'::regclass);


--
-- Name: sippeers id; Type: DEFAULT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.sippeers ALTER COLUMN id SET DEFAULT nextval('asterisk.sippeers_id_seq'::regclass);


--
-- Name: voicemail uniqueid; Type: DEFAULT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.voicemail ALTER COLUMN uniqueid SET DEFAULT nextval('asterisk.voicemail_uniqueid_seq'::regclass);


--
-- Data for Name: extensions; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.extensions (id, context, exten, priority, app, appdata) FROM stdin;
\.


--
-- Data for Name: iaxfriends; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.iaxfriends (id, name, type, username, mailbox, secret, dbsecret, context, regcontext, host, ipaddr, port, defaultip, sourceaddress, mask, regexten, regseconds, accountcode, mohinterpret, mohsuggest, inkeys, outkeys, language, callerid, cid_number, sendani, fullname, trunk, auth, maxauthreq, requirecalltoken, encryption, transfer, jitterbuffer, forcejitterbuffer, disallow, allow, codecpriority, qualify, qualifysmoothing, qualifyfreqok, qualifyfreqnotok, timezone, adsi, amaflags, setvar) FROM stdin;
\.


--
-- Data for Name: meetme; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.meetme (bookid, confno, starttime, endtime, pin, adminpin, opts, adminopts, recordingfilename, recordingformat, maxusers, members) FROM stdin;
\.


--
-- Data for Name: musiconhold; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.musiconhold (name, mode, directory, application, digit, sort, format, stamp) FROM stdin;
\.


--
-- Data for Name: musiconhold_entry; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.musiconhold_entry (name, "position", entry) FROM stdin;
\.


--
-- Data for Name: ps_aors; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_aors (id, contact, default_expiration, mailboxes, max_contacts, minimum_expiration, remove_existing, qualify_frequency, authenticate_qualify, maximum_expiration, outbound_proxy, support_path, qualify_timeout, voicemail_extension, remove_unavailable) FROM stdin;
1001	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1002	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1003	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1005	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1008	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1009	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1106	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1004	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1006	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1007	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1032	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1033	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1059	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1058	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1060	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1061	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1062	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1063	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1064	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1065	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1066	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1067	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1068	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1069	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1070	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1071	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1072	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1073	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1074	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1075	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1076	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1077	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1078	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1079	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1080	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1081	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1082	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1083	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1084	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1085	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1086	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1087	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1088	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1089	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1090	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1091	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1092	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1093	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1094	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1095	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1096	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1097	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1098	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1099	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1100	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1101	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1102	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1103	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1104	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1105	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1107	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1108	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1109	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1110	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1111	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1112	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1113	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1114	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1115	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1116	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1117	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1118	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1119	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1120	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1121	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1122	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1123	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1124	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1125	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1126	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1127	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1128	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1129	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1130	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1131	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1132	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1133	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1134	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1135	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1136	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1137	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1138	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1139	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1140	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1141	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1142	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1143	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1144	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1145	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1146	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1147	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1148	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1149	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1150	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1151	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1152	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1153	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1154	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1155	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1156	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1157	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1158	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1159	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1160	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1161	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1162	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1163	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1164	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1165	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1166	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1167	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1168	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1169	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1170	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1171	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1172	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1173	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1174	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1175	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1176	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1177	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1178	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1179	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1180	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1181	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1182	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1183	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1184	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1185	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1186	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1187	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1188	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1189	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1190	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1191	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1192	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1193	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1194	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1195	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1196	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1197	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1198	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1199	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1200	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1201	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1202	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1203	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1204	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1205	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1206	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1207	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1208	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1209	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1210	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1211	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1212	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1213	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1214	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1215	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1216	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1217	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1218	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1219	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1220	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1221	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1222	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1223	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1224	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1225	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1226	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1227	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1228	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1229	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1230	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1231	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1232	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1233	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1234	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1235	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1236	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1237	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1238	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1239	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1240	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1241	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1242	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1243	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1244	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1245	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1246	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1247	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1248	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1249	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1250	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1251	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1252	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1253	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1254	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1255	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1256	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1257	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1258	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1259	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1260	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1261	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1262	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1263	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1264	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1265	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1266	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1267	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1268	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1269	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1270	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1271	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1272	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1273	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1274	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1275	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1276	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1277	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1278	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1279	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1280	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1281	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1282	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1283	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1284	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1285	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1286	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1287	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1288	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1289	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1290	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1291	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1292	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1293	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1294	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1295	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1296	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1297	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1298	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1299	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1300	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1301	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1302	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1303	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1304	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1305	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1306	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1307	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1308	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1309	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1310	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1311	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1312	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1313	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1314	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1315	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1316	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1317	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1318	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1319	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1320	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1321	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1322	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1323	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1324	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1325	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1326	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1327	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1328	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1329	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1330	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1331	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1332	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1333	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1334	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1335	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1336	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1337	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1338	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1339	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1340	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1341	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1342	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1343	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1344	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1345	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1346	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1347	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1348	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1349	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1350	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1351	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1352	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1353	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1354	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1355	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1356	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1357	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1358	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1359	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1360	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1361	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1362	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1363	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1364	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1365	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1366	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1367	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1368	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1369	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1370	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1371	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1372	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1373	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1374	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1375	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1376	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1377	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1378	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1379	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1380	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1381	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1382	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1383	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1384	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1385	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1386	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1387	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1388	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1389	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1390	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1391	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1392	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1393	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1394	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1395	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1396	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1397	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1398	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1399	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1400	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1401	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1402	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1403	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1404	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1405	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1406	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1407	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1408	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1409	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1410	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1411	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1412	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1413	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1414	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1415	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1416	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1417	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1418	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1419	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1420	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1421	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1422	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1423	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1424	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1425	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1426	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1427	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1428	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1429	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1430	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1431	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1432	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1433	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1434	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1435	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1436	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1437	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1438	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1439	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1440	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1441	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1442	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1443	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1444	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1445	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1446	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1447	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1448	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1449	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1450	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1451	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1452	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1453	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1454	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1455	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1456	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1457	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1458	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1459	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1460	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1461	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1462	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1463	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1464	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1465	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1466	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1467	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1468	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1469	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1470	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1471	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1472	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1473	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1474	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1475	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1476	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1477	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1478	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1479	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1480	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1481	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1482	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1483	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1484	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1485	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1486	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1487	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1488	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1489	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1490	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1491	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1492	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1493	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1494	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1495	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1496	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1497	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1498	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1499	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1500	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1501	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1502	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1503	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
1504	\N	\N	\N	1	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: ps_asterisk_publications; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_asterisk_publications (id, devicestate_publish, mailboxstate_publish, device_state, device_state_filter, mailbox_state, mailbox_state_filter) FROM stdin;
\.


--
-- Data for Name: ps_auths; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_auths (id, auth_type, nonce_lifetime, md5_cred, password, realm, username, refresh_token, oauth_clientid, oauth_secret) FROM stdin;
1001-auth	\N	\N	\N	s8nbrg43	\N	1001	\N	\N	\N
1002-auth	\N	\N	\N	s8nbrg43	\N	1002	\N	\N	\N
1003-auth	\N	\N	\N	s8nbrg43	\N	1003	\N	\N	\N
1005-auth	\N	\N	\N	s8nbrg43	\N	1005	\N	\N	\N
1008-auth	\N	\N	\N	s8nbrg43	\N	1008	\N	\N	\N
1009-auth	\N	\N	\N	s8nbrg43	\N	1009	\N	\N	\N
1106-auth	\N	\N	\N	s8nbrg43	\N	1106	\N	\N	\N
1004-auth	\N	\N	\N	s8nbrg43	\N	1004	\N	\N	\N
1006-auth	\N	\N	\N	s8nbrg43	\N	1006	\N	\N	\N
1007-auth	\N	\N	\N	s8nbrg43	\N	1007	\N	\N	\N
1032-auth	\N	\N	\N	s8nbrg43	\N	1032	\N	\N	\N
1033-auth	\N	\N	\N	s8nbrg43	\N	1033	\N	\N	\N
1059-auth	\N	\N	\N	s8nbrg43	\N	1059	\N	\N	\N
1058-auth	\N	\N	\N	s8nbrg43	\N	1058	\N	\N	\N
1060-auth	\N	\N	\N	s8nbrg43	\N	1060	\N	\N	\N
1061-auth	\N	\N	\N	s8nbrg43	\N	1061	\N	\N	\N
1062-auth	\N	\N	\N	s8nbrg43	\N	1062	\N	\N	\N
1063-auth	\N	\N	\N	s8nbrg43	\N	1063	\N	\N	\N
1064-auth	\N	\N	\N	s8nbrg43	\N	1064	\N	\N	\N
1065-auth	\N	\N	\N	s8nbrg43	\N	1065	\N	\N	\N
1066-auth	\N	\N	\N	s8nbrg43	\N	1066	\N	\N	\N
1067-auth	\N	\N	\N	s8nbrg43	\N	1067	\N	\N	\N
1068-auth	\N	\N	\N	s8nbrg43	\N	1068	\N	\N	\N
1069-auth	\N	\N	\N	s8nbrg43	\N	1069	\N	\N	\N
1070-auth	\N	\N	\N	s8nbrg43	\N	1070	\N	\N	\N
1071-auth	\N	\N	\N	s8nbrg43	\N	1071	\N	\N	\N
1072-auth	\N	\N	\N	s8nbrg43	\N	1072	\N	\N	\N
1073-auth	\N	\N	\N	s8nbrg43	\N	1073	\N	\N	\N
1074-auth	\N	\N	\N	s8nbrg43	\N	1074	\N	\N	\N
1075-auth	\N	\N	\N	s8nbrg43	\N	1075	\N	\N	\N
1076-auth	\N	\N	\N	s8nbrg43	\N	1076	\N	\N	\N
1077-auth	\N	\N	\N	s8nbrg43	\N	1077	\N	\N	\N
1078-auth	\N	\N	\N	s8nbrg43	\N	1078	\N	\N	\N
1079-auth	\N	\N	\N	s8nbrg43	\N	1079	\N	\N	\N
1080-auth	\N	\N	\N	s8nbrg43	\N	1080	\N	\N	\N
1081-auth	\N	\N	\N	s8nbrg43	\N	1081	\N	\N	\N
1082-auth	\N	\N	\N	s8nbrg43	\N	1082	\N	\N	\N
1083-auth	\N	\N	\N	s8nbrg43	\N	1083	\N	\N	\N
1084-auth	\N	\N	\N	s8nbrg43	\N	1084	\N	\N	\N
1085-auth	\N	\N	\N	s8nbrg43	\N	1085	\N	\N	\N
1086-auth	\N	\N	\N	s8nbrg43	\N	1086	\N	\N	\N
1087-auth	\N	\N	\N	s8nbrg43	\N	1087	\N	\N	\N
1088-auth	\N	\N	\N	s8nbrg43	\N	1088	\N	\N	\N
1089-auth	\N	\N	\N	s8nbrg43	\N	1089	\N	\N	\N
1090-auth	\N	\N	\N	s8nbrg43	\N	1090	\N	\N	\N
1091-auth	\N	\N	\N	s8nbrg43	\N	1091	\N	\N	\N
1092-auth	\N	\N	\N	s8nbrg43	\N	1092	\N	\N	\N
1093-auth	\N	\N	\N	s8nbrg43	\N	1093	\N	\N	\N
1094-auth	\N	\N	\N	s8nbrg43	\N	1094	\N	\N	\N
1095-auth	\N	\N	\N	s8nbrg43	\N	1095	\N	\N	\N
1096-auth	\N	\N	\N	s8nbrg43	\N	1096	\N	\N	\N
1097-auth	\N	\N	\N	s8nbrg43	\N	1097	\N	\N	\N
1098-auth	\N	\N	\N	s8nbrg43	\N	1098	\N	\N	\N
1099-auth	\N	\N	\N	s8nbrg43	\N	1099	\N	\N	\N
1100-auth	\N	\N	\N	s8nbrg43	\N	1100	\N	\N	\N
1101-auth	\N	\N	\N	s8nbrg43	\N	1101	\N	\N	\N
1102-auth	\N	\N	\N	s8nbrg43	\N	1102	\N	\N	\N
1103-auth	\N	\N	\N	s8nbrg43	\N	1103	\N	\N	\N
1104-auth	\N	\N	\N	s8nbrg43	\N	1104	\N	\N	\N
1105-auth	\N	\N	\N	s8nbrg43	\N	1105	\N	\N	\N
1107-auth	\N	\N	\N	s8nbrg43	\N	1107	\N	\N	\N
1108-auth	\N	\N	\N	s8nbrg43	\N	1108	\N	\N	\N
1109-auth	\N	\N	\N	s8nbrg43	\N	1109	\N	\N	\N
1110-auth	\N	\N	\N	s8nbrg43	\N	1110	\N	\N	\N
1111-auth	\N	\N	\N	s8nbrg43	\N	1111	\N	\N	\N
1112-auth	\N	\N	\N	s8nbrg43	\N	1112	\N	\N	\N
1113-auth	\N	\N	\N	s8nbrg43	\N	1113	\N	\N	\N
1114-auth	\N	\N	\N	s8nbrg43	\N	1114	\N	\N	\N
1115-auth	\N	\N	\N	s8nbrg43	\N	1115	\N	\N	\N
1116-auth	\N	\N	\N	s8nbrg43	\N	1116	\N	\N	\N
1117-auth	\N	\N	\N	s8nbrg43	\N	1117	\N	\N	\N
1118-auth	\N	\N	\N	s8nbrg43	\N	1118	\N	\N	\N
1119-auth	\N	\N	\N	s8nbrg43	\N	1119	\N	\N	\N
1120-auth	\N	\N	\N	s8nbrg43	\N	1120	\N	\N	\N
1121-auth	\N	\N	\N	s8nbrg43	\N	1121	\N	\N	\N
1122-auth	\N	\N	\N	s8nbrg43	\N	1122	\N	\N	\N
1123-auth	\N	\N	\N	s8nbrg43	\N	1123	\N	\N	\N
1124-auth	\N	\N	\N	s8nbrg43	\N	1124	\N	\N	\N
1125-auth	\N	\N	\N	s8nbrg43	\N	1125	\N	\N	\N
1126-auth	\N	\N	\N	s8nbrg43	\N	1126	\N	\N	\N
1127-auth	\N	\N	\N	s8nbrg43	\N	1127	\N	\N	\N
1128-auth	\N	\N	\N	s8nbrg43	\N	1128	\N	\N	\N
1129-auth	\N	\N	\N	s8nbrg43	\N	1129	\N	\N	\N
1130-auth	\N	\N	\N	s8nbrg43	\N	1130	\N	\N	\N
1131-auth	\N	\N	\N	s8nbrg43	\N	1131	\N	\N	\N
1132-auth	\N	\N	\N	s8nbrg43	\N	1132	\N	\N	\N
1133-auth	\N	\N	\N	s8nbrg43	\N	1133	\N	\N	\N
1134-auth	\N	\N	\N	s8nbrg43	\N	1134	\N	\N	\N
1135-auth	\N	\N	\N	s8nbrg43	\N	1135	\N	\N	\N
1136-auth	\N	\N	\N	s8nbrg43	\N	1136	\N	\N	\N
1137-auth	\N	\N	\N	s8nbrg43	\N	1137	\N	\N	\N
1138-auth	\N	\N	\N	s8nbrg43	\N	1138	\N	\N	\N
1139-auth	\N	\N	\N	s8nbrg43	\N	1139	\N	\N	\N
1140-auth	\N	\N	\N	s8nbrg43	\N	1140	\N	\N	\N
1141-auth	\N	\N	\N	s8nbrg43	\N	1141	\N	\N	\N
1142-auth	\N	\N	\N	s8nbrg43	\N	1142	\N	\N	\N
1143-auth	\N	\N	\N	s8nbrg43	\N	1143	\N	\N	\N
1144-auth	\N	\N	\N	s8nbrg43	\N	1144	\N	\N	\N
1145-auth	\N	\N	\N	s8nbrg43	\N	1145	\N	\N	\N
1146-auth	\N	\N	\N	s8nbrg43	\N	1146	\N	\N	\N
1147-auth	\N	\N	\N	s8nbrg43	\N	1147	\N	\N	\N
1148-auth	\N	\N	\N	s8nbrg43	\N	1148	\N	\N	\N
1149-auth	\N	\N	\N	s8nbrg43	\N	1149	\N	\N	\N
1150-auth	\N	\N	\N	s8nbrg43	\N	1150	\N	\N	\N
1151-auth	\N	\N	\N	s8nbrg43	\N	1151	\N	\N	\N
1152-auth	\N	\N	\N	s8nbrg43	\N	1152	\N	\N	\N
1153-auth	\N	\N	\N	s8nbrg43	\N	1153	\N	\N	\N
1154-auth	\N	\N	\N	s8nbrg43	\N	1154	\N	\N	\N
1155-auth	\N	\N	\N	s8nbrg43	\N	1155	\N	\N	\N
1156-auth	\N	\N	\N	s8nbrg43	\N	1156	\N	\N	\N
1157-auth	\N	\N	\N	s8nbrg43	\N	1157	\N	\N	\N
1158-auth	\N	\N	\N	s8nbrg43	\N	1158	\N	\N	\N
1159-auth	\N	\N	\N	s8nbrg43	\N	1159	\N	\N	\N
1160-auth	\N	\N	\N	s8nbrg43	\N	1160	\N	\N	\N
1161-auth	\N	\N	\N	s8nbrg43	\N	1161	\N	\N	\N
1162-auth	\N	\N	\N	s8nbrg43	\N	1162	\N	\N	\N
1163-auth	\N	\N	\N	s8nbrg43	\N	1163	\N	\N	\N
1164-auth	\N	\N	\N	s8nbrg43	\N	1164	\N	\N	\N
1165-auth	\N	\N	\N	s8nbrg43	\N	1165	\N	\N	\N
1166-auth	\N	\N	\N	s8nbrg43	\N	1166	\N	\N	\N
1167-auth	\N	\N	\N	s8nbrg43	\N	1167	\N	\N	\N
1168-auth	\N	\N	\N	s8nbrg43	\N	1168	\N	\N	\N
1169-auth	\N	\N	\N	s8nbrg43	\N	1169	\N	\N	\N
1170-auth	\N	\N	\N	s8nbrg43	\N	1170	\N	\N	\N
1171-auth	\N	\N	\N	s8nbrg43	\N	1171	\N	\N	\N
1172-auth	\N	\N	\N	s8nbrg43	\N	1172	\N	\N	\N
1173-auth	\N	\N	\N	s8nbrg43	\N	1173	\N	\N	\N
1174-auth	\N	\N	\N	s8nbrg43	\N	1174	\N	\N	\N
1175-auth	\N	\N	\N	s8nbrg43	\N	1175	\N	\N	\N
1176-auth	\N	\N	\N	s8nbrg43	\N	1176	\N	\N	\N
1177-auth	\N	\N	\N	s8nbrg43	\N	1177	\N	\N	\N
1178-auth	\N	\N	\N	s8nbrg43	\N	1178	\N	\N	\N
1179-auth	\N	\N	\N	s8nbrg43	\N	1179	\N	\N	\N
1180-auth	\N	\N	\N	s8nbrg43	\N	1180	\N	\N	\N
1181-auth	\N	\N	\N	s8nbrg43	\N	1181	\N	\N	\N
1182-auth	\N	\N	\N	s8nbrg43	\N	1182	\N	\N	\N
1183-auth	\N	\N	\N	s8nbrg43	\N	1183	\N	\N	\N
1184-auth	\N	\N	\N	s8nbrg43	\N	1184	\N	\N	\N
1185-auth	\N	\N	\N	s8nbrg43	\N	1185	\N	\N	\N
1186-auth	\N	\N	\N	s8nbrg43	\N	1186	\N	\N	\N
1187-auth	\N	\N	\N	s8nbrg43	\N	1187	\N	\N	\N
1188-auth	\N	\N	\N	s8nbrg43	\N	1188	\N	\N	\N
1189-auth	\N	\N	\N	s8nbrg43	\N	1189	\N	\N	\N
1190-auth	\N	\N	\N	s8nbrg43	\N	1190	\N	\N	\N
1191-auth	\N	\N	\N	s8nbrg43	\N	1191	\N	\N	\N
1192-auth	\N	\N	\N	s8nbrg43	\N	1192	\N	\N	\N
1193-auth	\N	\N	\N	s8nbrg43	\N	1193	\N	\N	\N
1194-auth	\N	\N	\N	s8nbrg43	\N	1194	\N	\N	\N
1195-auth	\N	\N	\N	s8nbrg43	\N	1195	\N	\N	\N
1196-auth	\N	\N	\N	s8nbrg43	\N	1196	\N	\N	\N
1197-auth	\N	\N	\N	s8nbrg43	\N	1197	\N	\N	\N
1198-auth	\N	\N	\N	s8nbrg43	\N	1198	\N	\N	\N
1199-auth	\N	\N	\N	s8nbrg43	\N	1199	\N	\N	\N
1200-auth	\N	\N	\N	s8nbrg43	\N	1200	\N	\N	\N
1201-auth	\N	\N	\N	s8nbrg43	\N	1201	\N	\N	\N
1202-auth	\N	\N	\N	s8nbrg43	\N	1202	\N	\N	\N
1203-auth	\N	\N	\N	s8nbrg43	\N	1203	\N	\N	\N
1204-auth	\N	\N	\N	s8nbrg43	\N	1204	\N	\N	\N
1205-auth	\N	\N	\N	s8nbrg43	\N	1205	\N	\N	\N
1206-auth	\N	\N	\N	s8nbrg43	\N	1206	\N	\N	\N
1207-auth	\N	\N	\N	s8nbrg43	\N	1207	\N	\N	\N
1208-auth	\N	\N	\N	s8nbrg43	\N	1208	\N	\N	\N
1209-auth	\N	\N	\N	s8nbrg43	\N	1209	\N	\N	\N
1210-auth	\N	\N	\N	s8nbrg43	\N	1210	\N	\N	\N
1211-auth	\N	\N	\N	s8nbrg43	\N	1211	\N	\N	\N
1212-auth	\N	\N	\N	s8nbrg43	\N	1212	\N	\N	\N
1213-auth	\N	\N	\N	s8nbrg43	\N	1213	\N	\N	\N
1214-auth	\N	\N	\N	s8nbrg43	\N	1214	\N	\N	\N
1215-auth	\N	\N	\N	s8nbrg43	\N	1215	\N	\N	\N
1216-auth	\N	\N	\N	s8nbrg43	\N	1216	\N	\N	\N
1217-auth	\N	\N	\N	s8nbrg43	\N	1217	\N	\N	\N
1218-auth	\N	\N	\N	s8nbrg43	\N	1218	\N	\N	\N
1219-auth	\N	\N	\N	s8nbrg43	\N	1219	\N	\N	\N
1220-auth	\N	\N	\N	s8nbrg43	\N	1220	\N	\N	\N
1221-auth	\N	\N	\N	s8nbrg43	\N	1221	\N	\N	\N
1222-auth	\N	\N	\N	s8nbrg43	\N	1222	\N	\N	\N
1223-auth	\N	\N	\N	s8nbrg43	\N	1223	\N	\N	\N
1224-auth	\N	\N	\N	s8nbrg43	\N	1224	\N	\N	\N
1225-auth	\N	\N	\N	s8nbrg43	\N	1225	\N	\N	\N
1226-auth	\N	\N	\N	s8nbrg43	\N	1226	\N	\N	\N
1227-auth	\N	\N	\N	s8nbrg43	\N	1227	\N	\N	\N
1228-auth	\N	\N	\N	s8nbrg43	\N	1228	\N	\N	\N
1229-auth	\N	\N	\N	s8nbrg43	\N	1229	\N	\N	\N
1230-auth	\N	\N	\N	s8nbrg43	\N	1230	\N	\N	\N
1231-auth	\N	\N	\N	s8nbrg43	\N	1231	\N	\N	\N
1232-auth	\N	\N	\N	s8nbrg43	\N	1232	\N	\N	\N
1233-auth	\N	\N	\N	s8nbrg43	\N	1233	\N	\N	\N
1234-auth	\N	\N	\N	s8nbrg43	\N	1234	\N	\N	\N
1235-auth	\N	\N	\N	s8nbrg43	\N	1235	\N	\N	\N
1236-auth	\N	\N	\N	s8nbrg43	\N	1236	\N	\N	\N
1237-auth	\N	\N	\N	s8nbrg43	\N	1237	\N	\N	\N
1238-auth	\N	\N	\N	s8nbrg43	\N	1238	\N	\N	\N
1239-auth	\N	\N	\N	s8nbrg43	\N	1239	\N	\N	\N
1240-auth	\N	\N	\N	s8nbrg43	\N	1240	\N	\N	\N
1241-auth	\N	\N	\N	s8nbrg43	\N	1241	\N	\N	\N
1242-auth	\N	\N	\N	s8nbrg43	\N	1242	\N	\N	\N
1243-auth	\N	\N	\N	s8nbrg43	\N	1243	\N	\N	\N
1244-auth	\N	\N	\N	s8nbrg43	\N	1244	\N	\N	\N
1245-auth	\N	\N	\N	s8nbrg43	\N	1245	\N	\N	\N
1246-auth	\N	\N	\N	s8nbrg43	\N	1246	\N	\N	\N
1247-auth	\N	\N	\N	s8nbrg43	\N	1247	\N	\N	\N
1248-auth	\N	\N	\N	s8nbrg43	\N	1248	\N	\N	\N
1249-auth	\N	\N	\N	s8nbrg43	\N	1249	\N	\N	\N
1250-auth	\N	\N	\N	s8nbrg43	\N	1250	\N	\N	\N
1251-auth	\N	\N	\N	s8nbrg43	\N	1251	\N	\N	\N
1252-auth	\N	\N	\N	s8nbrg43	\N	1252	\N	\N	\N
1253-auth	\N	\N	\N	s8nbrg43	\N	1253	\N	\N	\N
1254-auth	\N	\N	\N	s8nbrg43	\N	1254	\N	\N	\N
1255-auth	\N	\N	\N	s8nbrg43	\N	1255	\N	\N	\N
1256-auth	\N	\N	\N	s8nbrg43	\N	1256	\N	\N	\N
1257-auth	\N	\N	\N	s8nbrg43	\N	1257	\N	\N	\N
1258-auth	\N	\N	\N	s8nbrg43	\N	1258	\N	\N	\N
1259-auth	\N	\N	\N	s8nbrg43	\N	1259	\N	\N	\N
1260-auth	\N	\N	\N	s8nbrg43	\N	1260	\N	\N	\N
1261-auth	\N	\N	\N	s8nbrg43	\N	1261	\N	\N	\N
1262-auth	\N	\N	\N	s8nbrg43	\N	1262	\N	\N	\N
1263-auth	\N	\N	\N	s8nbrg43	\N	1263	\N	\N	\N
1264-auth	\N	\N	\N	s8nbrg43	\N	1264	\N	\N	\N
1265-auth	\N	\N	\N	s8nbrg43	\N	1265	\N	\N	\N
1266-auth	\N	\N	\N	s8nbrg43	\N	1266	\N	\N	\N
1267-auth	\N	\N	\N	s8nbrg43	\N	1267	\N	\N	\N
1268-auth	\N	\N	\N	s8nbrg43	\N	1268	\N	\N	\N
1269-auth	\N	\N	\N	s8nbrg43	\N	1269	\N	\N	\N
1270-auth	\N	\N	\N	s8nbrg43	\N	1270	\N	\N	\N
1271-auth	\N	\N	\N	s8nbrg43	\N	1271	\N	\N	\N
1272-auth	\N	\N	\N	s8nbrg43	\N	1272	\N	\N	\N
1273-auth	\N	\N	\N	s8nbrg43	\N	1273	\N	\N	\N
1274-auth	\N	\N	\N	s8nbrg43	\N	1274	\N	\N	\N
1275-auth	\N	\N	\N	s8nbrg43	\N	1275	\N	\N	\N
1276-auth	\N	\N	\N	s8nbrg43	\N	1276	\N	\N	\N
1277-auth	\N	\N	\N	s8nbrg43	\N	1277	\N	\N	\N
1278-auth	\N	\N	\N	s8nbrg43	\N	1278	\N	\N	\N
1279-auth	\N	\N	\N	s8nbrg43	\N	1279	\N	\N	\N
1280-auth	\N	\N	\N	s8nbrg43	\N	1280	\N	\N	\N
1281-auth	\N	\N	\N	s8nbrg43	\N	1281	\N	\N	\N
1282-auth	\N	\N	\N	s8nbrg43	\N	1282	\N	\N	\N
1283-auth	\N	\N	\N	s8nbrg43	\N	1283	\N	\N	\N
1284-auth	\N	\N	\N	s8nbrg43	\N	1284	\N	\N	\N
1285-auth	\N	\N	\N	s8nbrg43	\N	1285	\N	\N	\N
1286-auth	\N	\N	\N	s8nbrg43	\N	1286	\N	\N	\N
1287-auth	\N	\N	\N	s8nbrg43	\N	1287	\N	\N	\N
1288-auth	\N	\N	\N	s8nbrg43	\N	1288	\N	\N	\N
1289-auth	\N	\N	\N	s8nbrg43	\N	1289	\N	\N	\N
1290-auth	\N	\N	\N	s8nbrg43	\N	1290	\N	\N	\N
1291-auth	\N	\N	\N	s8nbrg43	\N	1291	\N	\N	\N
1292-auth	\N	\N	\N	s8nbrg43	\N	1292	\N	\N	\N
1293-auth	\N	\N	\N	s8nbrg43	\N	1293	\N	\N	\N
1294-auth	\N	\N	\N	s8nbrg43	\N	1294	\N	\N	\N
1295-auth	\N	\N	\N	s8nbrg43	\N	1295	\N	\N	\N
1296-auth	\N	\N	\N	s8nbrg43	\N	1296	\N	\N	\N
1297-auth	\N	\N	\N	s8nbrg43	\N	1297	\N	\N	\N
1298-auth	\N	\N	\N	s8nbrg43	\N	1298	\N	\N	\N
1299-auth	\N	\N	\N	s8nbrg43	\N	1299	\N	\N	\N
1300-auth	\N	\N	\N	s8nbrg43	\N	1300	\N	\N	\N
1301-auth	\N	\N	\N	s8nbrg43	\N	1301	\N	\N	\N
1302-auth	\N	\N	\N	s8nbrg43	\N	1302	\N	\N	\N
1303-auth	\N	\N	\N	s8nbrg43	\N	1303	\N	\N	\N
1304-auth	\N	\N	\N	s8nbrg43	\N	1304	\N	\N	\N
1305-auth	\N	\N	\N	s8nbrg43	\N	1305	\N	\N	\N
1306-auth	\N	\N	\N	s8nbrg43	\N	1306	\N	\N	\N
1307-auth	\N	\N	\N	s8nbrg43	\N	1307	\N	\N	\N
1308-auth	\N	\N	\N	s8nbrg43	\N	1308	\N	\N	\N
1309-auth	\N	\N	\N	s8nbrg43	\N	1309	\N	\N	\N
1310-auth	\N	\N	\N	s8nbrg43	\N	1310	\N	\N	\N
1311-auth	\N	\N	\N	s8nbrg43	\N	1311	\N	\N	\N
1312-auth	\N	\N	\N	s8nbrg43	\N	1312	\N	\N	\N
1313-auth	\N	\N	\N	s8nbrg43	\N	1313	\N	\N	\N
1314-auth	\N	\N	\N	s8nbrg43	\N	1314	\N	\N	\N
1315-auth	\N	\N	\N	s8nbrg43	\N	1315	\N	\N	\N
1316-auth	\N	\N	\N	s8nbrg43	\N	1316	\N	\N	\N
1317-auth	\N	\N	\N	s8nbrg43	\N	1317	\N	\N	\N
1318-auth	\N	\N	\N	s8nbrg43	\N	1318	\N	\N	\N
1319-auth	\N	\N	\N	s8nbrg43	\N	1319	\N	\N	\N
1320-auth	\N	\N	\N	s8nbrg43	\N	1320	\N	\N	\N
1321-auth	\N	\N	\N	s8nbrg43	\N	1321	\N	\N	\N
1322-auth	\N	\N	\N	s8nbrg43	\N	1322	\N	\N	\N
1323-auth	\N	\N	\N	s8nbrg43	\N	1323	\N	\N	\N
1324-auth	\N	\N	\N	s8nbrg43	\N	1324	\N	\N	\N
1325-auth	\N	\N	\N	s8nbrg43	\N	1325	\N	\N	\N
1326-auth	\N	\N	\N	s8nbrg43	\N	1326	\N	\N	\N
1327-auth	\N	\N	\N	s8nbrg43	\N	1327	\N	\N	\N
1328-auth	\N	\N	\N	s8nbrg43	\N	1328	\N	\N	\N
1329-auth	\N	\N	\N	s8nbrg43	\N	1329	\N	\N	\N
1330-auth	\N	\N	\N	s8nbrg43	\N	1330	\N	\N	\N
1331-auth	\N	\N	\N	s8nbrg43	\N	1331	\N	\N	\N
1332-auth	\N	\N	\N	s8nbrg43	\N	1332	\N	\N	\N
1333-auth	\N	\N	\N	s8nbrg43	\N	1333	\N	\N	\N
1334-auth	\N	\N	\N	s8nbrg43	\N	1334	\N	\N	\N
1335-auth	\N	\N	\N	s8nbrg43	\N	1335	\N	\N	\N
1336-auth	\N	\N	\N	s8nbrg43	\N	1336	\N	\N	\N
1337-auth	\N	\N	\N	s8nbrg43	\N	1337	\N	\N	\N
1338-auth	\N	\N	\N	s8nbrg43	\N	1338	\N	\N	\N
1339-auth	\N	\N	\N	s8nbrg43	\N	1339	\N	\N	\N
1340-auth	\N	\N	\N	s8nbrg43	\N	1340	\N	\N	\N
1341-auth	\N	\N	\N	s8nbrg43	\N	1341	\N	\N	\N
1342-auth	\N	\N	\N	s8nbrg43	\N	1342	\N	\N	\N
1343-auth	\N	\N	\N	s8nbrg43	\N	1343	\N	\N	\N
1344-auth	\N	\N	\N	s8nbrg43	\N	1344	\N	\N	\N
1345-auth	\N	\N	\N	s8nbrg43	\N	1345	\N	\N	\N
1346-auth	\N	\N	\N	s8nbrg43	\N	1346	\N	\N	\N
1347-auth	\N	\N	\N	s8nbrg43	\N	1347	\N	\N	\N
1348-auth	\N	\N	\N	s8nbrg43	\N	1348	\N	\N	\N
1349-auth	\N	\N	\N	s8nbrg43	\N	1349	\N	\N	\N
1350-auth	\N	\N	\N	s8nbrg43	\N	1350	\N	\N	\N
1351-auth	\N	\N	\N	s8nbrg43	\N	1351	\N	\N	\N
1352-auth	\N	\N	\N	s8nbrg43	\N	1352	\N	\N	\N
1353-auth	\N	\N	\N	s8nbrg43	\N	1353	\N	\N	\N
1354-auth	\N	\N	\N	s8nbrg43	\N	1354	\N	\N	\N
1355-auth	\N	\N	\N	s8nbrg43	\N	1355	\N	\N	\N
1356-auth	\N	\N	\N	s8nbrg43	\N	1356	\N	\N	\N
1357-auth	\N	\N	\N	s8nbrg43	\N	1357	\N	\N	\N
1358-auth	\N	\N	\N	s8nbrg43	\N	1358	\N	\N	\N
1359-auth	\N	\N	\N	s8nbrg43	\N	1359	\N	\N	\N
1360-auth	\N	\N	\N	s8nbrg43	\N	1360	\N	\N	\N
1361-auth	\N	\N	\N	s8nbrg43	\N	1361	\N	\N	\N
1362-auth	\N	\N	\N	s8nbrg43	\N	1362	\N	\N	\N
1363-auth	\N	\N	\N	s8nbrg43	\N	1363	\N	\N	\N
1364-auth	\N	\N	\N	s8nbrg43	\N	1364	\N	\N	\N
1365-auth	\N	\N	\N	s8nbrg43	\N	1365	\N	\N	\N
1366-auth	\N	\N	\N	s8nbrg43	\N	1366	\N	\N	\N
1367-auth	\N	\N	\N	s8nbrg43	\N	1367	\N	\N	\N
1368-auth	\N	\N	\N	s8nbrg43	\N	1368	\N	\N	\N
1369-auth	\N	\N	\N	s8nbrg43	\N	1369	\N	\N	\N
1370-auth	\N	\N	\N	s8nbrg43	\N	1370	\N	\N	\N
1371-auth	\N	\N	\N	s8nbrg43	\N	1371	\N	\N	\N
1372-auth	\N	\N	\N	s8nbrg43	\N	1372	\N	\N	\N
1373-auth	\N	\N	\N	s8nbrg43	\N	1373	\N	\N	\N
1374-auth	\N	\N	\N	s8nbrg43	\N	1374	\N	\N	\N
1375-auth	\N	\N	\N	s8nbrg43	\N	1375	\N	\N	\N
1376-auth	\N	\N	\N	s8nbrg43	\N	1376	\N	\N	\N
1377-auth	\N	\N	\N	s8nbrg43	\N	1377	\N	\N	\N
1378-auth	\N	\N	\N	s8nbrg43	\N	1378	\N	\N	\N
1379-auth	\N	\N	\N	s8nbrg43	\N	1379	\N	\N	\N
1380-auth	\N	\N	\N	s8nbrg43	\N	1380	\N	\N	\N
1381-auth	\N	\N	\N	s8nbrg43	\N	1381	\N	\N	\N
1382-auth	\N	\N	\N	s8nbrg43	\N	1382	\N	\N	\N
1383-auth	\N	\N	\N	s8nbrg43	\N	1383	\N	\N	\N
1384-auth	\N	\N	\N	s8nbrg43	\N	1384	\N	\N	\N
1385-auth	\N	\N	\N	s8nbrg43	\N	1385	\N	\N	\N
1386-auth	\N	\N	\N	s8nbrg43	\N	1386	\N	\N	\N
1387-auth	\N	\N	\N	s8nbrg43	\N	1387	\N	\N	\N
1388-auth	\N	\N	\N	s8nbrg43	\N	1388	\N	\N	\N
1389-auth	\N	\N	\N	s8nbrg43	\N	1389	\N	\N	\N
1390-auth	\N	\N	\N	s8nbrg43	\N	1390	\N	\N	\N
1391-auth	\N	\N	\N	s8nbrg43	\N	1391	\N	\N	\N
1392-auth	\N	\N	\N	s8nbrg43	\N	1392	\N	\N	\N
1393-auth	\N	\N	\N	s8nbrg43	\N	1393	\N	\N	\N
1394-auth	\N	\N	\N	s8nbrg43	\N	1394	\N	\N	\N
1395-auth	\N	\N	\N	s8nbrg43	\N	1395	\N	\N	\N
1396-auth	\N	\N	\N	s8nbrg43	\N	1396	\N	\N	\N
1397-auth	\N	\N	\N	s8nbrg43	\N	1397	\N	\N	\N
1398-auth	\N	\N	\N	s8nbrg43	\N	1398	\N	\N	\N
1399-auth	\N	\N	\N	s8nbrg43	\N	1399	\N	\N	\N
1400-auth	\N	\N	\N	s8nbrg43	\N	1400	\N	\N	\N
1401-auth	\N	\N	\N	s8nbrg43	\N	1401	\N	\N	\N
1402-auth	\N	\N	\N	s8nbrg43	\N	1402	\N	\N	\N
1403-auth	\N	\N	\N	s8nbrg43	\N	1403	\N	\N	\N
1404-auth	\N	\N	\N	s8nbrg43	\N	1404	\N	\N	\N
1405-auth	\N	\N	\N	s8nbrg43	\N	1405	\N	\N	\N
1406-auth	\N	\N	\N	s8nbrg43	\N	1406	\N	\N	\N
1407-auth	\N	\N	\N	s8nbrg43	\N	1407	\N	\N	\N
1408-auth	\N	\N	\N	s8nbrg43	\N	1408	\N	\N	\N
1409-auth	\N	\N	\N	s8nbrg43	\N	1409	\N	\N	\N
1410-auth	\N	\N	\N	s8nbrg43	\N	1410	\N	\N	\N
1411-auth	\N	\N	\N	s8nbrg43	\N	1411	\N	\N	\N
1412-auth	\N	\N	\N	s8nbrg43	\N	1412	\N	\N	\N
1413-auth	\N	\N	\N	s8nbrg43	\N	1413	\N	\N	\N
1414-auth	\N	\N	\N	s8nbrg43	\N	1414	\N	\N	\N
1415-auth	\N	\N	\N	s8nbrg43	\N	1415	\N	\N	\N
1416-auth	\N	\N	\N	s8nbrg43	\N	1416	\N	\N	\N
1417-auth	\N	\N	\N	s8nbrg43	\N	1417	\N	\N	\N
1418-auth	\N	\N	\N	s8nbrg43	\N	1418	\N	\N	\N
1419-auth	\N	\N	\N	s8nbrg43	\N	1419	\N	\N	\N
1420-auth	\N	\N	\N	s8nbrg43	\N	1420	\N	\N	\N
1421-auth	\N	\N	\N	s8nbrg43	\N	1421	\N	\N	\N
1422-auth	\N	\N	\N	s8nbrg43	\N	1422	\N	\N	\N
1423-auth	\N	\N	\N	s8nbrg43	\N	1423	\N	\N	\N
1424-auth	\N	\N	\N	s8nbrg43	\N	1424	\N	\N	\N
1425-auth	\N	\N	\N	s8nbrg43	\N	1425	\N	\N	\N
1426-auth	\N	\N	\N	s8nbrg43	\N	1426	\N	\N	\N
1427-auth	\N	\N	\N	s8nbrg43	\N	1427	\N	\N	\N
1428-auth	\N	\N	\N	s8nbrg43	\N	1428	\N	\N	\N
1429-auth	\N	\N	\N	s8nbrg43	\N	1429	\N	\N	\N
1430-auth	\N	\N	\N	s8nbrg43	\N	1430	\N	\N	\N
1431-auth	\N	\N	\N	s8nbrg43	\N	1431	\N	\N	\N
1432-auth	\N	\N	\N	s8nbrg43	\N	1432	\N	\N	\N
1433-auth	\N	\N	\N	s8nbrg43	\N	1433	\N	\N	\N
1434-auth	\N	\N	\N	s8nbrg43	\N	1434	\N	\N	\N
1435-auth	\N	\N	\N	s8nbrg43	\N	1435	\N	\N	\N
1436-auth	\N	\N	\N	s8nbrg43	\N	1436	\N	\N	\N
1437-auth	\N	\N	\N	s8nbrg43	\N	1437	\N	\N	\N
1438-auth	\N	\N	\N	s8nbrg43	\N	1438	\N	\N	\N
1439-auth	\N	\N	\N	s8nbrg43	\N	1439	\N	\N	\N
1440-auth	\N	\N	\N	s8nbrg43	\N	1440	\N	\N	\N
1441-auth	\N	\N	\N	s8nbrg43	\N	1441	\N	\N	\N
1442-auth	\N	\N	\N	s8nbrg43	\N	1442	\N	\N	\N
1443-auth	\N	\N	\N	s8nbrg43	\N	1443	\N	\N	\N
1444-auth	\N	\N	\N	s8nbrg43	\N	1444	\N	\N	\N
1445-auth	\N	\N	\N	s8nbrg43	\N	1445	\N	\N	\N
1446-auth	\N	\N	\N	s8nbrg43	\N	1446	\N	\N	\N
1447-auth	\N	\N	\N	s8nbrg43	\N	1447	\N	\N	\N
1448-auth	\N	\N	\N	s8nbrg43	\N	1448	\N	\N	\N
1449-auth	\N	\N	\N	s8nbrg43	\N	1449	\N	\N	\N
1450-auth	\N	\N	\N	s8nbrg43	\N	1450	\N	\N	\N
1451-auth	\N	\N	\N	s8nbrg43	\N	1451	\N	\N	\N
1452-auth	\N	\N	\N	s8nbrg43	\N	1452	\N	\N	\N
1453-auth	\N	\N	\N	s8nbrg43	\N	1453	\N	\N	\N
1454-auth	\N	\N	\N	s8nbrg43	\N	1454	\N	\N	\N
1455-auth	\N	\N	\N	s8nbrg43	\N	1455	\N	\N	\N
1456-auth	\N	\N	\N	s8nbrg43	\N	1456	\N	\N	\N
1457-auth	\N	\N	\N	s8nbrg43	\N	1457	\N	\N	\N
1458-auth	\N	\N	\N	s8nbrg43	\N	1458	\N	\N	\N
1459-auth	\N	\N	\N	s8nbrg43	\N	1459	\N	\N	\N
1460-auth	\N	\N	\N	s8nbrg43	\N	1460	\N	\N	\N
1461-auth	\N	\N	\N	s8nbrg43	\N	1461	\N	\N	\N
1462-auth	\N	\N	\N	s8nbrg43	\N	1462	\N	\N	\N
1463-auth	\N	\N	\N	s8nbrg43	\N	1463	\N	\N	\N
1464-auth	\N	\N	\N	s8nbrg43	\N	1464	\N	\N	\N
1465-auth	\N	\N	\N	s8nbrg43	\N	1465	\N	\N	\N
1466-auth	\N	\N	\N	s8nbrg43	\N	1466	\N	\N	\N
1467-auth	\N	\N	\N	s8nbrg43	\N	1467	\N	\N	\N
1468-auth	\N	\N	\N	s8nbrg43	\N	1468	\N	\N	\N
1469-auth	\N	\N	\N	s8nbrg43	\N	1469	\N	\N	\N
1470-auth	\N	\N	\N	s8nbrg43	\N	1470	\N	\N	\N
1471-auth	\N	\N	\N	s8nbrg43	\N	1471	\N	\N	\N
1472-auth	\N	\N	\N	s8nbrg43	\N	1472	\N	\N	\N
1473-auth	\N	\N	\N	s8nbrg43	\N	1473	\N	\N	\N
1474-auth	\N	\N	\N	s8nbrg43	\N	1474	\N	\N	\N
1475-auth	\N	\N	\N	s8nbrg43	\N	1475	\N	\N	\N
1476-auth	\N	\N	\N	s8nbrg43	\N	1476	\N	\N	\N
1477-auth	\N	\N	\N	s8nbrg43	\N	1477	\N	\N	\N
1478-auth	\N	\N	\N	s8nbrg43	\N	1478	\N	\N	\N
1479-auth	\N	\N	\N	s8nbrg43	\N	1479	\N	\N	\N
1480-auth	\N	\N	\N	s8nbrg43	\N	1480	\N	\N	\N
1481-auth	\N	\N	\N	s8nbrg43	\N	1481	\N	\N	\N
1482-auth	\N	\N	\N	s8nbrg43	\N	1482	\N	\N	\N
1483-auth	\N	\N	\N	s8nbrg43	\N	1483	\N	\N	\N
1484-auth	\N	\N	\N	s8nbrg43	\N	1484	\N	\N	\N
1485-auth	\N	\N	\N	s8nbrg43	\N	1485	\N	\N	\N
1486-auth	\N	\N	\N	s8nbrg43	\N	1486	\N	\N	\N
1487-auth	\N	\N	\N	s8nbrg43	\N	1487	\N	\N	\N
1488-auth	\N	\N	\N	s8nbrg43	\N	1488	\N	\N	\N
1489-auth	\N	\N	\N	s8nbrg43	\N	1489	\N	\N	\N
1490-auth	\N	\N	\N	s8nbrg43	\N	1490	\N	\N	\N
1491-auth	\N	\N	\N	s8nbrg43	\N	1491	\N	\N	\N
1492-auth	\N	\N	\N	s8nbrg43	\N	1492	\N	\N	\N
1493-auth	\N	\N	\N	s8nbrg43	\N	1493	\N	\N	\N
1494-auth	\N	\N	\N	s8nbrg43	\N	1494	\N	\N	\N
1495-auth	\N	\N	\N	s8nbrg43	\N	1495	\N	\N	\N
1496-auth	\N	\N	\N	s8nbrg43	\N	1496	\N	\N	\N
1497-auth	\N	\N	\N	s8nbrg43	\N	1497	\N	\N	\N
1498-auth	\N	\N	\N	s8nbrg43	\N	1498	\N	\N	\N
1499-auth	\N	\N	\N	s8nbrg43	\N	1499	\N	\N	\N
1500-auth	\N	\N	\N	s8nbrg43	\N	1500	\N	\N	\N
1501-auth	\N	\N	\N	s8nbrg43	\N	1501	\N	\N	\N
1502-auth	\N	\N	\N	s8nbrg43	\N	1502	\N	\N	\N
1503-auth	\N	\N	\N	s8nbrg43	\N	1503	\N	\N	\N
1504-auth	\N	\N	\N	s8nbrg43	\N	1504	\N	\N	\N
\.


--
-- Data for Name: ps_contacts; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_contacts (id, uri, expiration_time, qualify_frequency, outbound_proxy, path, user_agent, qualify_timeout, reg_server, authenticate_qualify, via_addr, via_port, call_id, endpoint, prune_on_boot) FROM stdin;
\.


--
-- Data for Name: ps_domain_aliases; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_domain_aliases (id, domain) FROM stdin;
\.


--
-- Data for Name: ps_endpoint_id_ips; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_endpoint_id_ips (id, endpoint, match, srv_lookups, match_header) FROM stdin;
\.


--
-- Data for Name: ps_endpoints; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_endpoints (id, transport, aors, auth, context, disallow, allow, direct_media, connected_line_method, direct_media_method, direct_media_glare_mitigation, disable_direct_media_on_nat, dtmf_mode, external_media_address, force_rport, ice_support, identify_by, mailboxes, moh_suggest, outbound_auth, outbound_proxy, rewrite_contact, rtp_ipv6, rtp_symmetric, send_diversion, send_pai, send_rpid, timers_min_se, timers, timers_sess_expires, callerid, callerid_privacy, callerid_tag, "100rel", aggregate_mwi, trust_id_inbound, trust_id_outbound, use_ptime, use_avpf, media_encryption, inband_progress, call_group, pickup_group, named_call_group, named_pickup_group, device_state_busy_at, fax_detect, t38_udptl, t38_udptl_ec, t38_udptl_maxdatagram, t38_udptl_nat, t38_udptl_ipv6, tone_zone, language, one_touch_recording, record_on_feature, record_off_feature, rtp_engine, allow_transfer, allow_subscribe, sdp_owner, sdp_session, tos_audio, tos_video, sub_min_expiry, from_domain, from_user, mwi_from_user, dtls_verify, dtls_rekey, dtls_cert_file, dtls_private_key, dtls_cipher, dtls_ca_file, dtls_ca_path, dtls_setup, srtp_tag_32, media_address, redirect_method, set_var, cos_audio, cos_video, message_context, force_avp, media_use_received_transport, accountcode, user_eq_phone, moh_passthrough, media_encryption_optimistic, rpid_immediate, g726_non_standard, rtp_keepalive, rtp_timeout, rtp_timeout_hold, bind_rtp_to_media_address, voicemail_extension, mwi_subscribe_replaces_unsolicited, deny, permit, acl, contact_deny, contact_permit, contact_acl, subscribe_context, fax_detect_timeout, contact_user, preferred_codec_only, asymmetric_rtp_codec, rtcp_mux, allow_overlap, refer_blind_progress, notify_early_inuse_ringing, max_audio_streams, max_video_streams, webrtc, dtls_fingerprint, incoming_mwi_mailbox, bundle, dtls_auto_generate_cert, follow_early_media_fork, accept_multiple_sdp_answers, suppress_q850_reason_headers, trust_connected_line, send_connected_line, ignore_183_without_sdp, codec_prefs_incoming_offer, codec_prefs_outgoing_offer, codec_prefs_incoming_answer, codec_prefs_outgoing_answer, stir_shaken, send_history_info, allow_unauthenticated_options, t38_bind_udptl_to_media_address, geoloc_incoming_call_profile, geoloc_outgoing_call_profile, incoming_call_offer_pref, outgoing_call_offer_pref, stir_shaken_profile) FROM stdin;
1058	\N	1058	1058-auth	in	all	ulaw,vp8,h264	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1001	transport-wss	1001	1001-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1002	transport-wss	1002	1002-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1003	transport-wss	1003	1003-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1005	transport-wss	1005	1005-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1008	transport-wss	1008	1008-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1009	transport-wss	1009	1009-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1106	transport-wss	1106	1106-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1004	transport-wss	1004	1004-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1006	transport-wss	1006	1006-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1007	transport-wss	1007	1007-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1032	transport-wss	1032	1032-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1033	transport-wss	1033	1033-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	10	10	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1059	transport-wss	1059	1059-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1060	transport-wss	1060	1060-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1061	transport-wss	1061	1061-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1062	transport-wss	1062	1062-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1063	transport-wss	1063	1063-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1064	transport-wss	1064	1064-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1065	transport-wss	1065	1065-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1066	transport-wss	1066	1066-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1067	transport-wss	1067	1067-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1068	transport-wss	1068	1068-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1069	transport-wss	1069	1069-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1070	transport-wss	1070	1070-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1071	transport-wss	1071	1071-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1072	transport-wss	1072	1072-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1073	transport-wss	1073	1073-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1074	transport-wss	1074	1074-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1075	transport-wss	1075	1075-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1076	transport-wss	1076	1076-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1077	transport-wss	1077	1077-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1078	transport-wss	1078	1078-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1079	transport-wss	1079	1079-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1080	transport-wss	1080	1080-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1081	transport-wss	1081	1081-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1082	transport-wss	1082	1082-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1083	transport-wss	1083	1083-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1084	transport-wss	1084	1084-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1085	transport-wss	1085	1085-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1086	transport-wss	1086	1086-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1087	transport-wss	1087	1087-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1088	transport-wss	1088	1088-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1089	transport-wss	1089	1089-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1090	transport-wss	1090	1090-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1091	transport-wss	1091	1091-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1092	transport-wss	1092	1092-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1093	transport-wss	1093	1093-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1094	transport-wss	1094	1094-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1095	transport-wss	1095	1095-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1096	transport-wss	1096	1096-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1097	transport-wss	1097	1097-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1098	transport-wss	1098	1098-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1099	transport-wss	1099	1099-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1100	transport-wss	1100	1100-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1101	transport-wss	1101	1101-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1102	transport-wss	1102	1102-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1103	transport-wss	1103	1103-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1104	transport-wss	1104	1104-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1105	transport-wss	1105	1105-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1107	transport-wss	1107	1107-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1108	transport-wss	1108	1108-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1109	transport-wss	1109	1109-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1110	transport-wss	1110	1110-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1111	transport-wss	1111	1111-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1112	transport-wss	1112	1112-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1113	transport-wss	1113	1113-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1114	transport-wss	1114	1114-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1115	transport-wss	1115	1115-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1116	transport-wss	1116	1116-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1117	transport-wss	1117	1117-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1118	transport-wss	1118	1118-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1119	transport-wss	1119	1119-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1120	transport-wss	1120	1120-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1121	transport-wss	1121	1121-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1122	transport-wss	1122	1122-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1123	transport-wss	1123	1123-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1124	transport-wss	1124	1124-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1125	transport-wss	1125	1125-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1126	transport-wss	1126	1126-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1127	transport-wss	1127	1127-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1128	transport-wss	1128	1128-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1129	transport-wss	1129	1129-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1130	transport-wss	1130	1130-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1131	transport-wss	1131	1131-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1132	transport-wss	1132	1132-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1133	transport-wss	1133	1133-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1134	transport-wss	1134	1134-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1135	transport-wss	1135	1135-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1136	transport-wss	1136	1136-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1137	transport-wss	1137	1137-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1138	transport-wss	1138	1138-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1139	transport-wss	1139	1139-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1140	transport-wss	1140	1140-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1141	transport-wss	1141	1141-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1142	transport-wss	1142	1142-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1143	transport-wss	1143	1143-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1144	transport-wss	1144	1144-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1145	transport-wss	1145	1145-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1146	transport-wss	1146	1146-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1147	transport-wss	1147	1147-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1148	transport-wss	1148	1148-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1149	transport-wss	1149	1149-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1150	transport-wss	1150	1150-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1151	transport-wss	1151	1151-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1152	transport-wss	1152	1152-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1153	transport-wss	1153	1153-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1154	transport-wss	1154	1154-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1155	transport-wss	1155	1155-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1156	transport-wss	1156	1156-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1157	transport-wss	1157	1157-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1158	transport-wss	1158	1158-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1159	transport-wss	1159	1159-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1160	transport-wss	1160	1160-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1161	transport-wss	1161	1161-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1162	transport-wss	1162	1162-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1163	transport-wss	1163	1163-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1164	transport-wss	1164	1164-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1165	transport-wss	1165	1165-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1166	transport-wss	1166	1166-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1167	transport-wss	1167	1167-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1168	transport-wss	1168	1168-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1169	transport-wss	1169	1169-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1170	transport-wss	1170	1170-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1171	transport-wss	1171	1171-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1172	transport-wss	1172	1172-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1173	transport-wss	1173	1173-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1174	transport-wss	1174	1174-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1175	transport-wss	1175	1175-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1176	transport-wss	1176	1176-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1177	transport-wss	1177	1177-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1178	transport-wss	1178	1178-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1179	transport-wss	1179	1179-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1180	transport-wss	1180	1180-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1181	transport-wss	1181	1181-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1182	transport-wss	1182	1182-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1183	transport-wss	1183	1183-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1184	transport-wss	1184	1184-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1185	transport-wss	1185	1185-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1186	transport-wss	1186	1186-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1187	transport-wss	1187	1187-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1188	transport-wss	1188	1188-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1189	transport-wss	1189	1189-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1190	transport-wss	1190	1190-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1191	transport-wss	1191	1191-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1192	transport-wss	1192	1192-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1193	transport-wss	1193	1193-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1194	transport-wss	1194	1194-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1195	transport-wss	1195	1195-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1196	transport-wss	1196	1196-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1197	transport-wss	1197	1197-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1198	transport-wss	1198	1198-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1199	transport-wss	1199	1199-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1200	transport-wss	1200	1200-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1201	transport-wss	1201	1201-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1202	transport-wss	1202	1202-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1203	transport-wss	1203	1203-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1204	transport-wss	1204	1204-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1205	transport-wss	1205	1205-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1206	transport-wss	1206	1206-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1207	transport-wss	1207	1207-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1208	transport-wss	1208	1208-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1209	transport-wss	1209	1209-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1210	transport-wss	1210	1210-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1211	transport-wss	1211	1211-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1212	transport-wss	1212	1212-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1213	transport-wss	1213	1213-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1214	transport-wss	1214	1214-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1215	transport-wss	1215	1215-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1216	transport-wss	1216	1216-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1217	transport-wss	1217	1217-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1218	transport-wss	1218	1218-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1219	transport-wss	1219	1219-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1220	transport-wss	1220	1220-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1221	transport-wss	1221	1221-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1222	transport-wss	1222	1222-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1223	transport-wss	1223	1223-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1224	transport-wss	1224	1224-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1225	transport-wss	1225	1225-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1226	transport-wss	1226	1226-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1227	transport-wss	1227	1227-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1228	transport-wss	1228	1228-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1229	transport-wss	1229	1229-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1230	transport-wss	1230	1230-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1231	transport-wss	1231	1231-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1232	transport-wss	1232	1232-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1233	transport-wss	1233	1233-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1234	transport-wss	1234	1234-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1235	transport-wss	1235	1235-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1236	transport-wss	1236	1236-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1237	transport-wss	1237	1237-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1238	transport-wss	1238	1238-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1239	transport-wss	1239	1239-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1240	transport-wss	1240	1240-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1241	transport-wss	1241	1241-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1242	transport-wss	1242	1242-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1243	transport-wss	1243	1243-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1244	transport-wss	1244	1244-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1245	transport-wss	1245	1245-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1246	transport-wss	1246	1246-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1247	transport-wss	1247	1247-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1248	transport-wss	1248	1248-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1249	transport-wss	1249	1249-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1250	transport-wss	1250	1250-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1251	transport-wss	1251	1251-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1252	transport-wss	1252	1252-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1253	transport-wss	1253	1253-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1254	transport-wss	1254	1254-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1255	transport-wss	1255	1255-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1256	transport-wss	1256	1256-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1257	transport-wss	1257	1257-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1258	transport-wss	1258	1258-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1259	transport-wss	1259	1259-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1260	transport-wss	1260	1260-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1261	transport-wss	1261	1261-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1262	transport-wss	1262	1262-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1263	transport-wss	1263	1263-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1264	transport-wss	1264	1264-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1265	transport-wss	1265	1265-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1266	transport-wss	1266	1266-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1267	transport-wss	1267	1267-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1268	transport-wss	1268	1268-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1269	transport-wss	1269	1269-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1270	transport-wss	1270	1270-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1271	transport-wss	1271	1271-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1272	transport-wss	1272	1272-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1273	transport-wss	1273	1273-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1274	transport-wss	1274	1274-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1275	transport-wss	1275	1275-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1276	transport-wss	1276	1276-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1277	transport-wss	1277	1277-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1278	transport-wss	1278	1278-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1279	transport-wss	1279	1279-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1280	transport-wss	1280	1280-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1281	transport-wss	1281	1281-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1282	transport-wss	1282	1282-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1283	transport-wss	1283	1283-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1284	transport-wss	1284	1284-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1285	transport-wss	1285	1285-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1286	transport-wss	1286	1286-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1287	transport-wss	1287	1287-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1288	transport-wss	1288	1288-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1289	transport-wss	1289	1289-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1290	transport-wss	1290	1290-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1291	transport-wss	1291	1291-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1292	transport-wss	1292	1292-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1293	transport-wss	1293	1293-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1294	transport-wss	1294	1294-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1295	transport-wss	1295	1295-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1296	transport-wss	1296	1296-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1297	transport-wss	1297	1297-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1298	transport-wss	1298	1298-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1299	transport-wss	1299	1299-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1300	transport-wss	1300	1300-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1301	transport-wss	1301	1301-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1302	transport-wss	1302	1302-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1303	transport-wss	1303	1303-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1304	transport-wss	1304	1304-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1305	transport-wss	1305	1305-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1306	transport-wss	1306	1306-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1307	transport-wss	1307	1307-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1308	transport-wss	1308	1308-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1309	transport-wss	1309	1309-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1310	transport-wss	1310	1310-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1311	transport-wss	1311	1311-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1312	transport-wss	1312	1312-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1313	transport-wss	1313	1313-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1314	transport-wss	1314	1314-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1315	transport-wss	1315	1315-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1316	transport-wss	1316	1316-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1317	transport-wss	1317	1317-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1318	transport-wss	1318	1318-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1319	transport-wss	1319	1319-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1320	transport-wss	1320	1320-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1321	transport-wss	1321	1321-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1322	transport-wss	1322	1322-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1323	transport-wss	1323	1323-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1324	transport-wss	1324	1324-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1325	transport-wss	1325	1325-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1326	transport-wss	1326	1326-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1327	transport-wss	1327	1327-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1328	transport-wss	1328	1328-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1329	transport-wss	1329	1329-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1330	transport-wss	1330	1330-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1331	transport-wss	1331	1331-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1332	transport-wss	1332	1332-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1333	transport-wss	1333	1333-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1334	transport-wss	1334	1334-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1335	transport-wss	1335	1335-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1336	transport-wss	1336	1336-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1337	transport-wss	1337	1337-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1338	transport-wss	1338	1338-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1339	transport-wss	1339	1339-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1340	transport-wss	1340	1340-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1341	transport-wss	1341	1341-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1342	transport-wss	1342	1342-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1343	transport-wss	1343	1343-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1344	transport-wss	1344	1344-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1345	transport-wss	1345	1345-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1346	transport-wss	1346	1346-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1347	transport-wss	1347	1347-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1348	transport-wss	1348	1348-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1349	transport-wss	1349	1349-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1350	transport-wss	1350	1350-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1351	transport-wss	1351	1351-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1352	transport-wss	1352	1352-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1353	transport-wss	1353	1353-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1354	transport-wss	1354	1354-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1355	transport-wss	1355	1355-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1356	transport-wss	1356	1356-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1357	transport-wss	1357	1357-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1358	transport-wss	1358	1358-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1359	transport-wss	1359	1359-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1360	transport-wss	1360	1360-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1361	transport-wss	1361	1361-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1362	transport-wss	1362	1362-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1363	transport-wss	1363	1363-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1364	transport-wss	1364	1364-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1365	transport-wss	1365	1365-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1366	transport-wss	1366	1366-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1367	transport-wss	1367	1367-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1368	transport-wss	1368	1368-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1369	transport-wss	1369	1369-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1370	transport-wss	1370	1370-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1371	transport-wss	1371	1371-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1372	transport-wss	1372	1372-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1373	transport-wss	1373	1373-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1374	transport-wss	1374	1374-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1375	transport-wss	1375	1375-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1376	transport-wss	1376	1376-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1377	transport-wss	1377	1377-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1378	transport-wss	1378	1378-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1379	transport-wss	1379	1379-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1380	transport-wss	1380	1380-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1381	transport-wss	1381	1381-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1382	transport-wss	1382	1382-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1383	transport-wss	1383	1383-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1384	transport-wss	1384	1384-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1385	transport-wss	1385	1385-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1386	transport-wss	1386	1386-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1387	transport-wss	1387	1387-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1388	transport-wss	1388	1388-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1389	transport-wss	1389	1389-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1390	transport-wss	1390	1390-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1391	transport-wss	1391	1391-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1392	transport-wss	1392	1392-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1393	transport-wss	1393	1393-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1394	transport-wss	1394	1394-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1395	transport-wss	1395	1395-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1396	transport-wss	1396	1396-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1397	transport-wss	1397	1397-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1398	transport-wss	1398	1398-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1399	transport-wss	1399	1399-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1400	transport-wss	1400	1400-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1401	transport-wss	1401	1401-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1402	transport-wss	1402	1402-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1403	transport-wss	1403	1403-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1404	transport-wss	1404	1404-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1405	transport-wss	1405	1405-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1406	transport-wss	1406	1406-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1407	transport-wss	1407	1407-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1408	transport-wss	1408	1408-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1409	transport-wss	1409	1409-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1410	transport-wss	1410	1410-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1411	transport-wss	1411	1411-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1412	transport-wss	1412	1412-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1413	transport-wss	1413	1413-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1414	transport-wss	1414	1414-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1415	transport-wss	1415	1415-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1416	transport-wss	1416	1416-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1417	transport-wss	1417	1417-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1418	transport-wss	1418	1418-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1419	transport-wss	1419	1419-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1420	transport-wss	1420	1420-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1421	transport-wss	1421	1421-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1422	transport-wss	1422	1422-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1423	transport-wss	1423	1423-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1424	transport-wss	1424	1424-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1425	transport-wss	1425	1425-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1426	transport-wss	1426	1426-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1427	transport-wss	1427	1427-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1428	transport-wss	1428	1428-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1429	transport-wss	1429	1429-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1430	transport-wss	1430	1430-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1431	transport-wss	1431	1431-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1432	transport-wss	1432	1432-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1433	transport-wss	1433	1433-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1434	transport-wss	1434	1434-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1435	transport-wss	1435	1435-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1436	transport-wss	1436	1436-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1437	transport-wss	1437	1437-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1438	transport-wss	1438	1438-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1439	transport-wss	1439	1439-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1440	transport-wss	1440	1440-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1441	transport-wss	1441	1441-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1442	transport-wss	1442	1442-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1443	transport-wss	1443	1443-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1444	transport-wss	1444	1444-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1445	transport-wss	1445	1445-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1446	transport-wss	1446	1446-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1447	transport-wss	1447	1447-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1448	transport-wss	1448	1448-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1449	transport-wss	1449	1449-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1450	transport-wss	1450	1450-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1451	transport-wss	1451	1451-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1452	transport-wss	1452	1452-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1453	transport-wss	1453	1453-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1454	transport-wss	1454	1454-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1455	transport-wss	1455	1455-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1456	transport-wss	1456	1456-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1457	transport-wss	1457	1457-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1458	transport-wss	1458	1458-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1459	transport-wss	1459	1459-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1460	transport-wss	1460	1460-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1461	transport-wss	1461	1461-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1462	transport-wss	1462	1462-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1463	transport-wss	1463	1463-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1464	transport-wss	1464	1464-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1465	transport-wss	1465	1465-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1466	transport-wss	1466	1466-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1467	transport-wss	1467	1467-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1468	transport-wss	1468	1468-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1469	transport-wss	1469	1469-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1470	transport-wss	1470	1470-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1471	transport-wss	1471	1471-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1472	transport-wss	1472	1472-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1473	transport-wss	1473	1473-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1474	transport-wss	1474	1474-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1475	transport-wss	1475	1475-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1476	transport-wss	1476	1476-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1477	transport-wss	1477	1477-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1478	transport-wss	1478	1478-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1479	transport-wss	1479	1479-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1480	transport-wss	1480	1480-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1481	transport-wss	1481	1481-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1482	transport-wss	1482	1482-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1483	transport-wss	1483	1483-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1484	transport-wss	1484	1484-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1485	transport-wss	1485	1485-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1486	transport-wss	1486	1486-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1487	transport-wss	1487	1487-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1488	transport-wss	1488	1488-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1489	transport-wss	1489	1489-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1490	transport-wss	1490	1490-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1491	transport-wss	1491	1491-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1492	transport-wss	1492	1492-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1493	transport-wss	1493	1493-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1494	transport-wss	1494	1494-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1495	transport-wss	1495	1495-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1496	transport-wss	1496	1496-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1497	transport-wss	1497	1497-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1498	transport-wss	1498	1498-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1499	transport-wss	1499	1499-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1500	transport-wss	1500	1500-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1501	transport-wss	1501	1501-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1502	transport-wss	1502	1502-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1503	transport-wss	1503	1503-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1504	transport-wss	1504	1504-auth	in	all	ulaw,vp8,h264	no	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	yes	\N	\N	\N	100	100	yes	\N	\N	\N	yes	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: ps_globals; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_globals (id, max_forwards, user_agent, default_outbound_endpoint, debug, endpoint_identifier_order, max_initial_qualify_time, default_from_user, keep_alive_interval, regcontext, contact_expiration_check_interval, default_voicemail_extension, disable_multi_domain, unidentified_request_count, unidentified_request_period, unidentified_request_prune_interval, default_realm, mwi_tps_queue_high, mwi_tps_queue_low, mwi_disable_initial_unsolicited, ignore_uri_user_options, use_callerid_contact, send_contact_status_on_update_registration, taskprocessor_overload_trigger, norefersub, allow_sending_180_after_183) FROM stdin;
\.


--
-- Data for Name: ps_inbound_publications; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_inbound_publications (id, endpoint, "event_asterisk-devicestate", "event_asterisk-mwi") FROM stdin;
\.


--
-- Data for Name: ps_outbound_publishes; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_outbound_publishes (id, expiration, outbound_auth, outbound_proxy, server_uri, from_uri, to_uri, event, max_auth_attempts, transport, multi_user, "@body", "@context", "@exten") FROM stdin;
\.


--
-- Data for Name: ps_registrations; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_registrations (id, auth_rejection_permanent, client_uri, contact_user, expiration, max_retries, outbound_auth, outbound_proxy, retry_interval, forbidden_retry_interval, server_uri, transport, support_path, fatal_retry_interval, line, endpoint, support_outbound, contact_header_params, max_random_initial_delay) FROM stdin;
\.


--
-- Data for Name: ps_resource_list; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_resource_list (id, list_item, event, full_state, notification_batch_interval, resource_display_name) FROM stdin;
\.


--
-- Data for Name: ps_subscription_persistence; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_subscription_persistence (id, packet, src_name, src_port, transport_key, local_name, local_port, cseq, tag, endpoint, expires, contact_uri, prune_on_boot) FROM stdin;
\.


--
-- Data for Name: ps_systems; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_systems (id, timer_t1, timer_b, compact_headers, threadpool_initial_size, threadpool_auto_increment, threadpool_idle_timeout, threadpool_max_size, disable_tcp_switch, follow_early_media_fork, accept_multiple_sdp_answers, disable_rport) FROM stdin;
\.


--
-- Data for Name: ps_transports; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.ps_transports (id, async_operations, bind, ca_list_file, cert_file, cipher, domain, external_media_address, external_signaling_address, external_signaling_port, method, local_net, password, priv_key_file, protocol, require_client_cert, verify_client, verify_server, tos, cos, allow_reload, symmetric_transport, allow_wildcard_certs) FROM stdin;
\.


--
-- Data for Name: queue_members; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.queue_members (queue_name, interface, membername, state_interface, penalty, paused, uniqueid, wrapuptime, ringinuse) FROM stdin;
\.


--
-- Data for Name: queue_rules; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.queue_rules (rule_name, "time", min_penalty, max_penalty) FROM stdin;
\.


--
-- Data for Name: queues; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.queues (name, musiconhold, announce, context, timeout, ringinuse, setinterfacevar, setqueuevar, setqueueentryvar, monitor_format, membermacro, membergosub, queue_youarenext, queue_thereare, queue_callswaiting, queue_quantity1, queue_quantity2, queue_holdtime, queue_minutes, queue_minute, queue_seconds, queue_thankyou, queue_callerannounce, queue_reporthold, announce_frequency, announce_to_first_user, min_announce_frequency, announce_round_seconds, announce_holdtime, announce_position, announce_position_limit, periodic_announce, periodic_announce_frequency, relative_periodic_announce, random_periodic_announce, retry, wrapuptime, penaltymemberslimit, autofill, monitor_type, autopause, autopausedelay, autopausebusy, autopauseunavail, maxlen, servicelevel, strategy, joinempty, leavewhenempty, reportholdtime, memberdelay, weight, timeoutrestart, defaultrule, timeoutpriority) FROM stdin;
\.


--
-- Data for Name: sippeers; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.sippeers (id, name, ipaddr, port, regseconds, defaultuser, fullcontact, regserver, useragent, lastms, host, type, context, permit, deny, secret, md5secret, remotesecret, transport, dtmfmode, directmedia, nat, callgroup, pickupgroup, language, disallow, allow, insecure, trustrpid, progressinband, promiscredir, useclientcode, accountcode, setvar, callerid, amaflags, callcounter, busylevel, allowoverlap, allowsubscribe, videosupport, maxcallbitrate, rfc2833compensate, mailbox, "session-timers", "session-expires", "session-minse", "session-refresher", t38pt_usertpsource, regexten, fromdomain, fromuser, qualify, defaultip, rtptimeout, rtpholdtimeout, sendrpid, outboundproxy, callbackextension, timert1, timerb, qualifyfreq, constantssrc, contactpermit, contactdeny, usereqphone, textsupport, faxdetect, buggymwi, auth, fullname, trunkname, cid_number, callingpres, mohinterpret, mohsuggest, parkinglot, hasvoicemail, subscribemwi, vmexten, autoframing, rtpkeepalive, "call-limit", g726nonstandard, ignoresdpversion, allowtransfer, dynamic, path, supportpath) FROM stdin;
\.


--
-- Data for Name: voicemail; Type: TABLE DATA; Schema: asterisk; Owner: dls_user
--

COPY asterisk.voicemail (uniqueid, context, mailbox, password, fullname, alias, email, pager, attach, attachfmt, serveremail, language, tz, deletevoicemail, saycid, sendvoicemail, review, tempgreetwarn, operator, envelope, sayduration, forcename, forcegreetings, callback, dialout, exitcontext, maxmsg, volgain, imapuser, imappassword, imapserver, imapport, imapflags, stamp) FROM stdin;
\.


--
-- Name: extensions_id_seq; Type: SEQUENCE SET; Schema: asterisk; Owner: dls_user
--

SELECT pg_catalog.setval('asterisk.extensions_id_seq', 1, false);


--
-- Name: iaxfriends_id_seq; Type: SEQUENCE SET; Schema: asterisk; Owner: dls_user
--

SELECT pg_catalog.setval('asterisk.iaxfriends_id_seq', 1, false);


--
-- Name: meetme_bookid_seq; Type: SEQUENCE SET; Schema: asterisk; Owner: dls_user
--

SELECT pg_catalog.setval('asterisk.meetme_bookid_seq', 1, false);


--
-- Name: sippeers_id_seq; Type: SEQUENCE SET; Schema: asterisk; Owner: dls_user
--

SELECT pg_catalog.setval('asterisk.sippeers_id_seq', 1, false);


--
-- Name: voicemail_uniqueid_seq; Type: SEQUENCE SET; Schema: asterisk; Owner: dls_user
--

SELECT pg_catalog.setval('asterisk.voicemail_uniqueid_seq', 1, false);


--
-- Name: extensions extensions_context_exten_priority_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.extensions
    ADD CONSTRAINT extensions_context_exten_priority_key UNIQUE (context, exten, priority);


--
-- Name: extensions extensions_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.extensions
    ADD CONSTRAINT extensions_pkey PRIMARY KEY (id);


--
-- Name: iaxfriends iaxfriends_name_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.iaxfriends
    ADD CONSTRAINT iaxfriends_name_key UNIQUE (name);


--
-- Name: iaxfriends iaxfriends_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.iaxfriends
    ADD CONSTRAINT iaxfriends_pkey PRIMARY KEY (id);


--
-- Name: meetme meetme_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.meetme
    ADD CONSTRAINT meetme_pkey PRIMARY KEY (bookid);


--
-- Name: musiconhold_entry musiconhold_entry_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.musiconhold_entry
    ADD CONSTRAINT musiconhold_entry_pkey PRIMARY KEY (name, "position");


--
-- Name: musiconhold musiconhold_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.musiconhold
    ADD CONSTRAINT musiconhold_pkey PRIMARY KEY (name);


--
-- Name: ps_aors ps_aors_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_aors
    ADD CONSTRAINT ps_aors_id_key UNIQUE (id);


--
-- Name: ps_asterisk_publications ps_asterisk_publications_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_asterisk_publications
    ADD CONSTRAINT ps_asterisk_publications_id_key UNIQUE (id);


--
-- Name: ps_auths ps_auths_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_auths
    ADD CONSTRAINT ps_auths_id_key UNIQUE (id);


--
-- Name: ps_contacts ps_contacts_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_contacts
    ADD CONSTRAINT ps_contacts_id_key UNIQUE (id);


--
-- Name: ps_contacts ps_contacts_uq; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_contacts
    ADD CONSTRAINT ps_contacts_uq UNIQUE (id, reg_server);


--
-- Name: ps_domain_aliases ps_domain_aliases_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_domain_aliases
    ADD CONSTRAINT ps_domain_aliases_id_key UNIQUE (id);


--
-- Name: ps_endpoint_id_ips ps_endpoint_id_ips_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_endpoint_id_ips
    ADD CONSTRAINT ps_endpoint_id_ips_id_key UNIQUE (id);


--
-- Name: ps_endpoints ps_endpoints_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_endpoints
    ADD CONSTRAINT ps_endpoints_id_key UNIQUE (id);


--
-- Name: ps_globals ps_globals_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_globals
    ADD CONSTRAINT ps_globals_id_key UNIQUE (id);


--
-- Name: ps_inbound_publications ps_inbound_publications_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_inbound_publications
    ADD CONSTRAINT ps_inbound_publications_id_key UNIQUE (id);


--
-- Name: ps_outbound_publishes ps_outbound_publishes_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_outbound_publishes
    ADD CONSTRAINT ps_outbound_publishes_id_key UNIQUE (id);


--
-- Name: ps_registrations ps_registrations_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_registrations
    ADD CONSTRAINT ps_registrations_id_key UNIQUE (id);


--
-- Name: ps_resource_list ps_resource_list_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_resource_list
    ADD CONSTRAINT ps_resource_list_id_key UNIQUE (id);


--
-- Name: ps_subscription_persistence ps_subscription_persistence_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_subscription_persistence
    ADD CONSTRAINT ps_subscription_persistence_id_key UNIQUE (id);


--
-- Name: ps_systems ps_systems_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_systems
    ADD CONSTRAINT ps_systems_id_key UNIQUE (id);


--
-- Name: ps_transports ps_transports_id_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.ps_transports
    ADD CONSTRAINT ps_transports_id_key UNIQUE (id);


--
-- Name: queue_members queue_members_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.queue_members
    ADD CONSTRAINT queue_members_pkey PRIMARY KEY (queue_name, interface);


--
-- Name: queue_members queue_members_uniqueid_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.queue_members
    ADD CONSTRAINT queue_members_uniqueid_key UNIQUE (uniqueid);


--
-- Name: queues queues_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.queues
    ADD CONSTRAINT queues_pkey PRIMARY KEY (name);


--
-- Name: sippeers sippeers_name_key; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.sippeers
    ADD CONSTRAINT sippeers_name_key UNIQUE (name);


--
-- Name: sippeers sippeers_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.sippeers
    ADD CONSTRAINT sippeers_pkey PRIMARY KEY (id);


--
-- Name: voicemail voicemail_pkey; Type: CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.voicemail
    ADD CONSTRAINT voicemail_pkey PRIMARY KEY (uniqueid);


--
-- Name: iaxfriends_host_port; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX iaxfriends_host_port ON asterisk.iaxfriends USING btree (host, port);


--
-- Name: iaxfriends_ipaddr_port; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX iaxfriends_ipaddr_port ON asterisk.iaxfriends USING btree (ipaddr, port);


--
-- Name: iaxfriends_name; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX iaxfriends_name ON asterisk.iaxfriends USING btree (name);


--
-- Name: iaxfriends_name_host; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX iaxfriends_name_host ON asterisk.iaxfriends USING btree (name, host);


--
-- Name: iaxfriends_name_ipaddr_port; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX iaxfriends_name_ipaddr_port ON asterisk.iaxfriends USING btree (name, ipaddr, port);


--
-- Name: meetme_confno_start_end; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX meetme_confno_start_end ON asterisk.meetme USING btree (confno, starttime, endtime);


--
-- Name: ps_aors_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_aors_id ON asterisk.ps_aors USING btree (id);


--
-- Name: ps_aors_qualifyfreq_contact; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_aors_qualifyfreq_contact ON asterisk.ps_aors USING btree (qualify_frequency, contact);


--
-- Name: ps_asterisk_publications_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_asterisk_publications_id ON asterisk.ps_asterisk_publications USING btree (id);


--
-- Name: ps_auths_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_auths_id ON asterisk.ps_auths USING btree (id);


--
-- Name: ps_contacts_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_contacts_id ON asterisk.ps_contacts USING btree (id);


--
-- Name: ps_contacts_qualifyfreq_exp; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_contacts_qualifyfreq_exp ON asterisk.ps_contacts USING btree (qualify_frequency, expiration_time);


--
-- Name: ps_domain_aliases_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_domain_aliases_id ON asterisk.ps_domain_aliases USING btree (id);


--
-- Name: ps_endpoint_id_ips_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_endpoint_id_ips_id ON asterisk.ps_endpoint_id_ips USING btree (id);


--
-- Name: ps_endpoints_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_endpoints_id ON asterisk.ps_endpoints USING btree (id);


--
-- Name: ps_globals_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_globals_id ON asterisk.ps_globals USING btree (id);


--
-- Name: ps_inbound_publications_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_inbound_publications_id ON asterisk.ps_inbound_publications USING btree (id);


--
-- Name: ps_outbound_publishes_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_outbound_publishes_id ON asterisk.ps_outbound_publishes USING btree (id);


--
-- Name: ps_registrations_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_registrations_id ON asterisk.ps_registrations USING btree (id);


--
-- Name: ps_resource_list_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_resource_list_id ON asterisk.ps_resource_list USING btree (id);


--
-- Name: ps_subscription_persistence_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_subscription_persistence_id ON asterisk.ps_subscription_persistence USING btree (id);


--
-- Name: ps_systems_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_systems_id ON asterisk.ps_systems USING btree (id);


--
-- Name: ps_transports_id; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX ps_transports_id ON asterisk.ps_transports USING btree (id);


--
-- Name: sippeers_host_port; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX sippeers_host_port ON asterisk.sippeers USING btree (host, port);


--
-- Name: sippeers_ipaddr_port; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX sippeers_ipaddr_port ON asterisk.sippeers USING btree (ipaddr, port);


--
-- Name: sippeers_name; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX sippeers_name ON asterisk.sippeers USING btree (name);


--
-- Name: sippeers_name_host; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX sippeers_name_host ON asterisk.sippeers USING btree (name, host);


--
-- Name: voicemail_context; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX voicemail_context ON asterisk.voicemail USING btree (context);


--
-- Name: voicemail_imapuser; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX voicemail_imapuser ON asterisk.voicemail USING btree (imapuser);


--
-- Name: voicemail_mailbox; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX voicemail_mailbox ON asterisk.voicemail USING btree (mailbox);


--
-- Name: voicemail_mailbox_context; Type: INDEX; Schema: asterisk; Owner: dls_user
--

CREATE INDEX voicemail_mailbox_context ON asterisk.voicemail USING btree (mailbox, context);


--
-- Name: musiconhold_entry fk_musiconhold_entry_name_musiconhold; Type: FK CONSTRAINT; Schema: asterisk; Owner: dls_user
--

ALTER TABLE ONLY asterisk.musiconhold_entry
    ADD CONSTRAINT fk_musiconhold_entry_name_musiconhold FOREIGN KEY (name) REFERENCES asterisk.musiconhold(name);


--
-- PostgreSQL database dump complete
--

