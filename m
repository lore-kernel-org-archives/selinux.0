Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024464;
	b=BfQoxDk+G9MoxfDC2mfI7B5X3At21mfTuU39Y4geOjETQWRnbQJt1qcgD3bFR2pxVasD
	 eIIojFYWzVq+qWX/pbzr8T5eR4coKTiechnK9iwBvdUIikt+FIuB74OARDLGUVj5rF1FO
	 pnyEPL/DE2zjPg92MgrgcQOXLjT2GGEm5hxTSfh7go8shANKI/wmnAv5Q72LHO15YPwNq
	 416iZg1PEUA3THfRYSvHW1Fg1jaUUWf/FVs+W6HV8XVEOK9V7Ee0sJPRUgU+geMCYejUW
	 N4xceRmuLLDNhxASILzw87r/gYiCcW4JMll73UHFw8X4OQySSlKQz3IRLImsewsdBtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024464;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TMjixcYxchy/6r9TMbrLMk3JG1zNYodUbKDNLlfBmhQ=;
	b=r2F/RYzQcDU8LA4KV1nZERP+D0M4RA+cUpwRM9aIU9bWrXmxDL0Pkgc2kz3KWfI6agpW
	 M1vj6QFzaQ1u1Nt2nORqVku3Ik0Wa1as6Im1EqIyQCy5SgItJr+qDT9Qyo8vhBCYjKt5h
	 BvxZpmobu7+ihy0cDV1hcx7czgClE4MuJ6TvRpckojj+abzda7GOo5IikX7meHXds1keF
	 ccN/cwXxq+zBXmsMWNoLo2WSo7aVAvGfcwhJe+A0bjaMtZmAQjSnkVA4k9L5oEAD2Npzw
	 TvaAHFz8E0s/yhd039Lv1ASEbfPOrprAebxTnvmE8/k36GizwDLByhUemazWSHmZEiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Eg8BUny2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0075.outbound.protection.office365.us [23.103.208.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C889606A32D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C889606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Eg8BUny2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=sAYrTv2GhN7dVjWhqgHS6kPfLFVrRext3TOk0c3GaSWzdXF+D26G4VgbTHnImB8QV8tLo1YD8JSW6Xe82H/pH93kqdcOUp2XEHgkppFkYPH5QAeIb2G5lE0ZGBFxSgeu9vBmnJU02Tx2xE43TrjcFqdRezHyql2GVT6WlnP37ZAxSJb6AYW7BRO5TnmOVZlPKDBbclBWuK5j6bqG8iZHo1Oxw/oABw9QEaoyxfhmvXEEcY0gGAomtINkJFLP5j68RcO79i/Sm3Ys5OoohEJCBQrfevF4dR4wrJ/05clAsmhkiTD0aEp1HHpcoU1z3hldxEVHv2nhja9btJzon5sRkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TMjixcYxchy/6r9TMbrLMk3JG1zNYodUbKDNLlfBmhQ=;
 b=boMdv6BF2aI+RcCY0PiVDLh6K3cREGmLD54DXianDzExqZWR5sJRGe5WbwzTZ6K0CqSoFBuhsPRngKOzf3RWUUbnPLspl6TxtLMPmmqyLJ4d9w95VnBudRw6eD12kmQb25bPiPm34FFIUUNnyhHnrrVfYeCZF/epJ+cKK2hQnqRft5Lfs6XcHlRpwjOhte7t5TmM70C7EXaBo2VX8jEV1wvoI1NWc00X3LU8BsaiDk8Msp5lboXGGAND6a8NPCYrNi1ln/ZQ8jUb8hs/cToq27ojVTZjmJ8+0gmXwkujy9uubpHHJgvEKYi1HlIJFyj/7WIpyaYuE9ky35rbKiLGEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TMjixcYxchy/6r9TMbrLMk3JG1zNYodUbKDNLlfBmhQ=;
 b=Eg8BUny2RF94DzgWo2jEnWN7LiXP6XMkQ7WKSnG5fOhg73JOoOJf4AzcOUroo++PzlYLgbsvCIHLAwUwxD9iwTN1ejr3HHmWNvcbjXeyNEn36fZSttnemUXLFhXY4zHaq1I5ebe+4t2ELWY7HRDHIN78IlHmPuVAs3c7YSesoT+l3HsrRxx1xx/T2zJ1jOF8fWPih6PtgO3Gxeob7E0ZIq8Jinqbw+UQlwd+glVLR8s/9sbJy/3/ChPzWV0kBXZEUgbB+0GTMj5j6WAhZoms/2L51VVuoC7DjG/8t24Z5WEGaaDW+UOB0hcVDFsCCKmyX59mZqvUq/tAA9SLZ6Bzgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by PH3P110MB2101.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b0::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 21:27:35 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Fri, 11 Dec 2026
 21:27:35 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 4/5] mcstrans: Error reporting for glob failures
Date: Fri, 11 Dec 2026 16:27:12 -0500
Message-ID: <20261211212714.1174-5-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0036.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1bb::20) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:175::16)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|PH3P110MB2101:EE_
X-MS-Office365-Filtering-Correlation-Id: e662be60-4fc3-4ebd-fda0-08df57cd9299
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|22082099003|38350700014|261021123027099003|10067099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	R4V/6eTKzEL+vwg5yTtGycGcY+1B+tIKskkyHAUFokdAX4o404U5GHOCGaWn3SvPWpE2pF4Q4yZWl4snQw3GzVL4P+xIK/ZMC1z9T9qxDApZUpoRXvfLWa1Ve0Wqvf83xEPUXyMI6UAe4dhUgsrvj8h5Iz8uY51DMtcngAponmMLoJr5VGqNEQpfG2JGEB+xARyXByGyoeNNhlDdMv1fYnfX2mD9VUYWHdcchbrK62lcY/Qjb1ukmIe3JyZcDONpIQ8OnpCuzrmCEENnscMW3bbNQ/Y+uyuFRrgE5wA8znz0wo8T6/2YZQJc/OL6WG+//WDTPhL+Emv0T8seYr4R0LPAzIn3rAjSagJ5a8hNBtu8wEeVaD+D+xTlp4FJ7j0L4K1FbnrQOW7PjhPrvd/aT3unm79UyiGOeObEn9TE7bj3r6hGW6vI8K7q2OV8GaW5oE2AlLoplospu1xS/VOtNCO5Dgp9lXJGkwHnqsI7LeqAQY//Y/suClaILZ7jTDZsCA/y4G04PAKhxzjbjUBUoQZy7bIA4TusUqkKdrrQxsYw9xwgUkM9VySonBI8YrPpHgyxvLT1du6FKoxIXBpJmcdLpp3wsk4qKaUVSFlAw9s7GmQBI59KLM1pdQZtgNjT04wYMoK7sRZiVoeR55w144qy8xLDYZ8jhnENRtimTjomtuzmIinK1s/uEGWn1JFiWOCPbxP+1IpUM6472ZaSLHAzsdHAEzVss4axgjknBGY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(22082099003)(38350700014)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v6Sc7Hs4Gr8f7tcUyssrj7dVyuDy3EWfYcKJ/0gZCDXSV1LFrH81TFOqodIz?=
 =?us-ascii?Q?NRIEBGV5OaOJjah6eH3zLdUR1w/1lHzzJhYgcF4CEeDvOZ5PzyXbykXnodKF?=
 =?us-ascii?Q?UFaXGw4HN+w/EXU1Awtj+8G/axTumWF5j8sgwI4+JqyLCchyA3+TOCJmHWeX?=
 =?us-ascii?Q?Il/8gHMk2068IwfCgbwUFewgUyO7TeiaeGXypgMMt53b52yt9Qe4eZ4sd6SX?=
 =?us-ascii?Q?g07Mvr7Ddwjv4wBZCLXr9WQYEvTMxN7Fy45K0FfUa61S8QaKv30cAjoczzJi?=
 =?us-ascii?Q?APNZ+bi9/Z3Q6iZJoPsCnhV1lRTjVpvu3j2CrWLvfs22+s3AmZIShhIT/5dQ?=
 =?us-ascii?Q?qsaia5MQMfIXM1jOn18X8MuuP8NFJmiKO3lMYOqlxhMGY083Pvc0vSao2eBa?=
 =?us-ascii?Q?AW/7BQ/1zN913yUFsjunBNOuK6aMfsaMWDwgJlB0GwCLncw0zg/UTGkrsou5?=
 =?us-ascii?Q?EYDINZmn3r0gogSkAxsyxNLxv8vsqEpaZiO4Ck01asNi3H7koISMi98z24om?=
 =?us-ascii?Q?/eilWyuHFRDNygTecLH3pdH/JffCIYwfQ+zWEdz2kLKlxebSwNCl+Y+E6Vho?=
 =?us-ascii?Q?zuPiDgcZxEjAtRtyfD01DRT5wgVQVjgD+zjWiDIhjf1Vmk9LZPoHCMJj6UW6?=
 =?us-ascii?Q?KIplROXrOsoEeVJBgGlkz4BlBAMUYsTh27HZWDozjfIS3AaOC1VYhbNzfEk9?=
 =?us-ascii?Q?UAlrq03tW/i9Opy2cOJ/dojunS60JcVxgc2ZqGZ9KO158Q/wC0uPlMMlImRQ?=
 =?us-ascii?Q?vPfYHKULlSlnzq0qpGM9/JOI2slGfg3G/HboMa6hqrxijcU/JlivPMxYAH7l?=
 =?us-ascii?Q?ByqKMXjg44hdqoegzSFHC47vX/gBshz0KswAyyG4ds6VahQd6eSDxfcaJNEZ?=
 =?us-ascii?Q?TogGsETh5CB+YF/zoNklskYAA7PbL2u96chGja46DE+kYEeeS9F1l/NWggeI?=
 =?us-ascii?Q?pmfUhUeoDGSp2pTuV1p8bjbVC6gj1jiUDQySy9JpErEzBKX3Tv0u3NzXQ7lN?=
 =?us-ascii?Q?CEza1KAQj51YqT3r6ielWxPIu0H9nj9a1cJcuE9vw0knoNAH49VmaVfGrWO2?=
 =?us-ascii?Q?9wKuV79vHzyiPLsWdifhqP4KHDmLdwF4iDwNEOJj9AChGDqgfBwqBAwo+hyf?=
 =?us-ascii?Q?Y6RpFrGLboVmxlO3xp2Ub51bLVIyjttZVq5/cwXL48zTcM0zw0WNdYWe39jq?=
 =?us-ascii?Q?ezkmSjTzOQ+xm1zzQYEkZ8qakbGTElMgIbUoh4OIW1VlfayL9wS3LnfJ7RbA?=
 =?us-ascii?Q?GQTxBzX6cePuGs99+Pk+rciy5LOJvCsrIlJPV9rlR5kOogq67AAkIVKywjla?=
 =?us-ascii?Q?Kgl6albM1dexvpLRtCP7XG4fjVLWe4qBiUJuwhTzFZ90dV/11w63V1cGLYYB?=
 =?us-ascii?Q?Yt0he8VRmJBYncHyKWOPpE6tEFHNl083AyLQciZt6ovgJ2hU+LBrzdy88gJh?=
 =?us-ascii?Q?admy5YvzLYbpdJf82zo4V0uQ6ugG5VISq2JFCnR9I+k5eQcrA6fxs2DLCyn7?=
 =?us-ascii?Q?F+latr0xNnvII1v6c+DEpVZLhDwatA9ylttjSuvLBazWKGrDuXFVF5IUZXHF?=
 =?us-ascii?Q?b7mcKqatqjVaCXa/MDCsTdX7cqNjXerP55hIid71HMNk5+nIZb+KH0NgNy59?=
 =?us-ascii?Q?LIeYHj3KSe53VlXmG9H3Gm0AUX/u/3vCK9SZsJmTZFKUj43QViPivfVusFVk?=
 =?us-ascii?Q?Yd2tPTeb+vPD8qj+HaDI0e8NSig=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e662be60-4fc3-4ebd-fda0-08df57cd9299
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:35.0656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config files supports Include statements, which might
contain globs. If the glob fails, we now emit a diagnostic message
prior to exiting.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index adef0b1a..3ed616b0 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -794,6 +794,7 @@ static int read_translations(const char *filename, process_trans_state *state);
  */
 static int process_trans(char *buffer, process_trans_state *state)
 {
+	int rc;
 	char op = '\0';
 
 	state->lineno++;
@@ -875,9 +876,21 @@ static int process_trans(char *buffer, process_trans_state *state)
 
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
-		glob_t g;
+		glob_t g = { 0 };
 		g.gl_offs = 0;
-		if (glob(tok, GLOB_ERR, NULL, &g) != 0) {
+		rc = glob(tok, GLOB_ERR, NULL, &g);
+		if (rc != 0) {
+			if (rc == GLOB_NOMATCH) {
+				syslog(LOG_ERR,
+				       "%s:%d Could not find included file %s",
+				       state->filename, state->lineno, tok);
+			} else if (rc == GLOB_NOSPACE) {
+				syslog(LOG_ERR, "%s:%d Out of Memory Error",
+				       state->filename, state->lineno);
+			} else {
+				syslog(LOG_ERR, "%s:%d Error searching for %s",
+				       state->filename, state->lineno, tok);
+			}
 			globfree(&g);
 			return -1;
 		}
-- 
2.56.1.windows.2

