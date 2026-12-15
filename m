Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368021;
	b=uUDvxiNGa1d3LYTYU8tcNl9iixiJenQMWPZCJXROwX+5XFpDVO1ciYsh3+7yN5c78Wbc
	 makaqPj90mAwzXB6h3Uwyjcnx/pjvIVqgOGkAEPzc/crlgXJJmLitaCCNWF4X8lSDqFl1
	 +UD4AgeJ1zhJk7mtM6Sieqx5knT48sXMyx6Oj5IbrfKFpgZH+A5RBu+O8svFXq4M/HcTw
	 6VubSAKdjlfXIK21DTt8bhVjS4Tt8L88A9okhewZUcO461WYQP7sse9WWXdU+NJ14tHvf
	 C6sVFFOovMFnRPmKzOd/L4L6h9hHVq3Rpv7SO+w8q5qc/tEzXwMkQSqD3LQ67Sx/psQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368021;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:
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
	bh=DeP62bUs5VdLXc+aJBkJWR3NQraW7aZpXIWW/082hIo=;
	b=kW+cO5SJi7t55vRN9huOqpBMIA+Ahc825TynEQ9rF05xrHy93yFTcIY60CTt/eYUsZJF
	 7idOz0D+E4keajFUl9DvIVvyJnBV7Q0c6Si9DVN90nZF5GkC27rt7I+fUUWgHL17GUdeS
	 MilbyY5Y+vKlSfzBTJpzO/mwtaFlM7j+FR7Ak4qSGzvdTdZrvZxJDfG3m9IjWlbI53yi/
	 KqpBsL24P6GoiIg2SW/vX1oF7HWA6+LGg0ajApw4CwXofFy65x9GxGaniYyT5/fHF2mXu
	 zXFgikdZ6S63vA/t6ajDbhZilrdAkKOnWR6OzKJB3dU97Pbfg7YBmPuymJziEnhZsAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=XGeHu3Vz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0079.outbound.protection.office365.us [23.103.208.79])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527FA606A681
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527FA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=XGeHu3Vz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=zWsOb8StENFdV+HKrnwCLR5qmMaYUN7xMDHGAm7wniSSslqHtdJXwmWIYAqNpk1ANkw/ImL4YqgCRsyq1VOCLtTwY1XYq86V3XNts9w5JpKcKpDeoyLJJVbB45SrZSnc1msrd88dfRaPcwEa4Mg2IuwovKMGeClmRjxp4xUbhNnMO0gb3078C3gfOxnsW4QL03Nc4HLqPeqXwIGNqR4gRgGxtBrnhiIcp7fd08idL4cXLLnQZtmS+e5exZ1/LnSakdckpMVurhSB1AkEBeMdqtkzCg13Uck/cvpxU/R/6B2EFcUsgPFOtW7jv5BM4hwqxpcqhJ/MHaVL7hN2G07h9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeP62bUs5VdLXc+aJBkJWR3NQraW7aZpXIWW/082hIo=;
 b=DS9gJyU+pfyqGQ2zNgNgOhYOkviJ03QiOXY5wXUPvNwmo/PXSHgmHS851La5bQoSfq0IeMKCXICOihc0Z5ZKMRqfejVptWBHiM/SRi9+gPa9xfLmWQO137arkrNKgO0Qlsa8H7oLuOwmqranXg42jgarA5ueyngfPQNesTkhYN/NsjzKhexCrsNu53f65B7aexXxcMdFlwhX0Y8sJ2sUksXz8vBnNrmUHTBx1X3Uv5Z0ZO3anoroax2kYajMbQE/bmxW4mSVQGc0Z70MtettYTCBZiYvbd1nAOYoH0HUVxQ3imMZgQkLR3E3aD4+gcHMvtOfHGeWok7n3s4E9FugZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeP62bUs5VdLXc+aJBkJWR3NQraW7aZpXIWW/082hIo=;
 b=XGeHu3VzPSrbzXEQJ+Phn8tSIqzjtGpnFDNRZHPTK9QvztY6NmHbj3fGvbPjBObQno4MF75uU9neFOe39LpFK1ergMW0hS78AXWIgTHgYfq2Mj6EyoeWh3AtW9/tX3FelFEgGer884lYWgv3HCi0S5FMh6Bnd4/ePjjwH+zI1QzG+sxjjIU/tpGYkKL8o4MbomchQ/C+l4w3jglqWmnd+DWMBgUU7g2QXOvBx7/GynYKJkUOsqiI6c4JPz5xhY1UnaCQWiKfnuT+hAUdZ50IZE1AxPSEMHr4uGHXvyg3P4ZsMgsr+2o9h5zkF+UD1hXrHWm6v/HOIPKetpTs99PgOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BNYP110MB3075.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1f7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 20:53:23 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Tue, 15 Dec 2026
 20:53:23 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v2 userspace 1/5] mcstrans: Fix reloading of setrans.conf
Date: Tue, 15 Dec 2026 15:53:13 -0500
Message-ID: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1P110CA0024.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:14f::31) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|BNYP110MB3075:EE_
X-MS-Office365-Filtering-Correlation-Id: 40954aea-6c1d-47ec-a3a5-08df5aed7599
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|366016|1800799024|5023799004|56012099006|261009223027099003|6133799003|3023799007|55112099003|18002099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	SfnXkUTDG0GRRzi14knqql1wkfAKASk925bzOTwY+8l8ZhXnXNXAWRr/XNF/j0vj68nsQROjlIxNe21YP2EKiVg/2IjEUARTCnedwl5Q0U4C9n4MhoQTYH8CeMW4zy8vPsixTVBWYE1eykemqhqvAlMw6ZoWlvLnImqykgfXZH8FQmbtgvBnIudKAQAxAKrOoQeyE4OM/nXPW6RCdxyYCHdickXkwKiq+5blUYVcve6m40z0hu7SL6Slgiv5/spCBwqAunz1Ey75QDQssuxfJRs31gH32NxmAGZL4EHVUC4Xm2F15dXVPTd9n6age0YrGVujHzIn8kz7btbzn+rTiHKlsIqlXJSDeFlpwSHpDFS2ipzkF9aaD84TSDfp6UsbNWiKGIW6PVJk/maSS0bM+0tqUB7Zb4UdnzF48V0XJJkxB6XwQ0+Hg7zUgaCduOwDDK70ipARw3lNhrl0TZ8UyGx8KgS9WS9IOKD2Eu681PrNrDku6lnswnDqgGE2SPqu+iDDSY1tJIPF4B3ZzS1bd9g3eTrEyesMqvVw161RZNXnUw/Weh01Vd5Ug5RnJpwy9yuEV+0kCOufBi/jcYUnFbajJ0x00aYgvPyTNLoBaSSTGCjVS0rbaVUHJf0sOEtNpVEaJhWR+TL1hsOcr9G07XrZnr/ed9dXDSpOkIvo7o2qIJKyEpg/feq8hEZYnRddT+LhiX9BFFcbLF868+OuYtkStuVha7738VcfEoL0aDM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(1800799024)(5023799004)(56012099006)(261009223027099003)(6133799003)(3023799007)(55112099003)(18002099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?r08EieDY9hdlfcb4p08l3Avj8/YpFGQUFUwnxbshrGA/SLAl+82iUR3wWaGV?=
 =?us-ascii?Q?oli+7HvaBtnxeSKBnjEgf4PhvMWWq1zUQOKxU0fXUkJ72E79tOpA951lXdpT?=
 =?us-ascii?Q?t1VMsdtHlUgcs02pPS/pxC9g3p6lAoB26IbukxQoAGlLtG118Tm0U7XBjduP?=
 =?us-ascii?Q?urtdGJazdSTL4tktAhFscUR5d+YCat+nFus0/0u6xXZi+VDUXIT/3SVCIadK?=
 =?us-ascii?Q?1E0KIcbxlF65mAhbLbBqkooR9g2vFu0yeZ2GdDbOVWS/24U2VQGlYTbBBkqp?=
 =?us-ascii?Q?YNsNGd+eiR2dcLnO7PCbcydVjWhK/uG3ECrHn/SGwp849k1D234dKYqKv5Og?=
 =?us-ascii?Q?yOPJWAMjmirRwIh+jxY/Wfq1yS2MXKrYCjXEcWVaNi7aQxM0duQsXls2RQ6i?=
 =?us-ascii?Q?zxp7CkfCDxbHsDbTqAlnDBmP5EuE050kWtxRxWF/TTYPVZY9NdO+ZQMekqor?=
 =?us-ascii?Q?2ZAphxutVCXFo7N7q19ZkI0x4z1X4V7U4WCveOVMyOJLGnX0UGWYcT6jnBWl?=
 =?us-ascii?Q?rLKIaxV4KzSZe+m9F3tNHvfil/hUTDGFosKe8yumYKGsJb7TgmD9esVq9dg+?=
 =?us-ascii?Q?1ILMyLDEJKt2xUTBYnV8ltAefjk9BUS/cVvYbQDPlXwUVExB1ulSxVGpZhwQ?=
 =?us-ascii?Q?+t7cTw3A8YLXdEoWfoZZrpQdJ4e8arhSoX4KcvOjGnOknmAJ9YTtX53m33BT?=
 =?us-ascii?Q?WhJUPAejqZMJ/bf59E2mN1aFtfb2vtZCxsRQYOU7vAilOjAXOj+n/+nTr/C7?=
 =?us-ascii?Q?Bh6Dc6xxKlnYp8+PFDxlrm211BUsR+bP+r2XN6jFDjiv4myLvVXI57UplpWt?=
 =?us-ascii?Q?c7NKVxRCjpacbemfOXZmFNA1BfaH25uj/ETwYYAwKB8iapoFZyULyjEAfAG7?=
 =?us-ascii?Q?cYugFuF8gFL8RTNB20SDgFA98GsuPgmNvnukvkNpSEUaHpCXDu97K+3Pn7HT?=
 =?us-ascii?Q?k746kc/NwvnbEZYOce5mKnqpl4dwTBUS2zwdLVaTKyMAsgeTEYukCu6NtXXJ?=
 =?us-ascii?Q?AigZHvHs1VjIDH0n+A9WIGYWM+AOTTU+HCRqQ1G1EFFHcR/MHD7T6cQVAAi5?=
 =?us-ascii?Q?1M2fWK57CMvBd0wtwCQ6nTBm7LslfPM7JMkUGagwKZm1bbfH0pBpKz/fazPc?=
 =?us-ascii?Q?ZkrpmScsQnipinQLQBavP8W5tuXGxnhtEPYfhT1NCTY4J9OXVaxhmkLX0pow?=
 =?us-ascii?Q?Ual+V5uNKWiNZo7E8AGP1ADY7q3GsBLW6jci20s3UOSfluA2RVH7aTiuaC3H?=
 =?us-ascii?Q?ACBy5O3Qa7y2PecJjSIXimq8P/fWgK339KuLPTbdernLG28aGFVA8YFPMnLk?=
 =?us-ascii?Q?trLWplBhiNpnm29jvj0DaDiJmVoCrmz+8ChjygEN0o5utFV1a4UuygUP4Je2?=
 =?us-ascii?Q?X1hiqHxQidjAYqeLcjDmLPhTDyPHHmBG34+MjbsC31uuWFDGufQIIFDQtUVN?=
 =?us-ascii?Q?OgjvSh9PCECsKYEU0BdfUzAgzUDfq8LSssSeJeCaq0szoBB//3kpNB3lVO7a?=
 =?us-ascii?Q?NZJ2dKO0OOIzUio1Iwf1K1l1oNPY8DdinwVJ2IJhGRPBrfg5xljrQOSskD66?=
 =?us-ascii?Q?xuFGGlPaexJHR0+4cPMU9nLxu0E7s94vAR8vtK5d7yOm66g7GV8V+/MZy+dj?=
 =?us-ascii?Q?p6Il91f4fIn7jPaW5VQ6tZLcqZCEr2rU3cVsdgSA7AlSQoTWs2a7Ch1qyp3o?=
 =?us-ascii?Q?w5hiHT211wUBuEzB7bDR7JzgHPI=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40954aea-6c1d-47ec-a3a5-08df5aed7599
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:53:23.8861
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNYP110MB3075

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Parsing the setrans.conf configuration was, and continues to be, a
stateful process. Previously, this state was managed through the use of
static variables in process_trans, which would need to be explicitly
reset during finish_context_translations.

This commit moves the parser state from static variables to an explicit
stack allocated state parameter that is passed as an argument to process_trans.
This allows us to explicitly reinitialize the state whenever
init_translations is called. This also allows us to address a more minor
bug where the line number was persisting through Include directives,
resulting in poor diagnostics.

In addition to the above, the parse also sets some global state with the
details of the configuration being loaded. This state is cleared by
mcstransd explicitly calling finish_context_translations() prior to
init_translations(). The only change needed for this portion was
including maxbit in the globals that get reset.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 149 ++++++++++++++++++++++++----------------
 1 file changed, 88 insertions(+), 61 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 723aadca..e88e5cbe 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -149,6 +149,18 @@ static unsigned int hash(const char *str)
 	return hash;
 }
 
+/*
+ * The state used while processing a configuration file.
+ */
+typedef struct {
+	domain_t *domain;
+	word_group_t *group;
+	int base_classification;
+	int lineno;
+	const char *filename;
+	unsigned int depth;
+} process_trans_state;
+
 static context_map_node_t *new_cache_node(const char *key, const char *value)
 {
 	context_map_node_t *node = calloc(1, sizeof(*node));
@@ -752,23 +764,18 @@ err:
 	return -1;
 }
 
-static domain_t *parser_domain;
-static word_group_t *group;
-static int base_classification;
-static int lineno = 0;
-
-static int read_translations(const char *filename);
+static int read_translations(const char *filename, process_trans_state *state);
 
 /* Process line from translation file.
    Remove white space and set raw do data before the "=" and tok to data after it
    Modifies the data pointed to by the buffer parameter
  */
-static int process_trans(char *buffer)
+static int process_trans(char *buffer, process_trans_state *state)
 {
 	char op = '\0';
 
-	lineno++;
-	log_debug("%d: %s", lineno, buffer);
+	state->lineno++;
+	log_debug("%d: %s", state->lineno, buffer);
 
 	/* zap leading whitespace */
 	buffer = triml(buffer, "\t ");
@@ -789,7 +796,8 @@ static int process_trans(char *buffer)
 
 	char *delim = strpbrk(buffer, "=!>");
 	if (!delim) {
-		syslog(LOG_ERR, "invalid line (no !, = or >) %d", lineno);
+		syslog(LOG_ERR, "invalid line (no !, = or >) %d",
+		       state->lineno);
 		return -1;
 	}
 
@@ -803,12 +811,12 @@ static int process_trans(char *buffer)
 	tok = triml(tok, "\t ");
 
 	if (!*raw) {
-		syslog(LOG_ERR, "invalid line %d", lineno);
+		syslog(LOG_ERR, "invalid line %d", state->lineno);
 		return -1;
 	}
 
 	if (!*tok) {
-		syslog(LOG_ERR, "invalid line %d", lineno);
+		syslog(LOG_ERR, "invalid line %d", state->lineno);
 		return -1;
 	}
 
@@ -818,26 +826,27 @@ static int process_trans(char *buffer)
 	}
 
 	if (!strcmp(raw, "Domain")) {
-		parser_domain = create_domain(tok);
-		if (!parser_domain)
+		state->domain = create_domain(tok);
+		if (!state->domain)
 			return -1;
-		group = NULL;
+		state->group = NULL;
 		return 0;
 	}
 
-	if (!parser_domain) {
-		parser_domain = create_domain("Default");
-		if (!parser_domain)
+	if (!state->domain) {
+		state->domain = create_domain("Default");
+		if (!state->domain)
 			return -1;
-		group = NULL;
+		state->group = NULL;
 	}
 
-	if (!group && (!strcmp(raw, "Whitespace") || !strcmp(raw, "Join") ||
-		       !strcmp(raw, "Prefix") || !strcmp(raw, "Suffix") ||
-		       !strcmp(raw, "Default"))) {
+	if (!state->group &&
+	    (!strcmp(raw, "Whitespace") || !strcmp(raw, "Join") ||
+	     !strcmp(raw, "Prefix") || !strcmp(raw, "Suffix") ||
+	     !strcmp(raw, "Default"))) {
 		syslog(LOG_ERR,
 		       "expected  ModifierGroup declaration on line %d",
-		       lineno);
+		       state->lineno);
 		return -1;
 	}
 
@@ -850,98 +859,115 @@ static int process_trans(char *buffer)
 			return -1;
 		}
 		for (n = 0; n < g.gl_pathc; n++) {
-			if (read_translations(g.gl_pathv[n]) < 0) {
+			if (read_translations(g.gl_pathv[n], state) < 0) {
 				globfree(&g);
 				return -1;
 			}
 		}
 		globfree(&g);
 	} else if (!strcmp(raw, "Base")) {
-		base_classification = 1;
+		state->base_classification = 1;
 	} else if (!strcmp(raw, "ModifierGroup")) {
-		group = create_group(&parser_domain->groups, tok);
-		if (!group)
+		state->group = create_group(&state->domain->groups, tok);
+		if (!state->group)
 			return -1;
-		base_classification = 0;
+		state->base_classification = 0;
 	} else if (!strcmp(raw, "Whitespace")) {
-		if (update(&group->whitespace, tok) < 0)
+		if (update(&state->group->whitespace, tok) < 0)
 			return -1;
 	} else if (!strcmp(raw, "Join")) {
-		if (update(&group->join, tok) < 0)
+		if (update(&state->group->join, tok) < 0)
 			return -1;
 	} else if (!strcmp(raw, "Prefix")) {
-		if (append(&group->prefixes, tok) < 0)
+		if (append(&state->group->prefixes, tok) < 0)
 			return -1;
 	} else if (!strcmp(raw, "Suffix")) {
-		if (append(&group->suffixes, tok) < 0)
+		if (append(&state->group->suffixes, tok) < 0)
 			return -1;
 	} else if (!strcmp(raw, "Default")) {
 		ebitmap_t empty;
 		ebitmap_init(&empty);
-		if (parse_ebitmap(&group->def, &empty, tok) < 0) {
-			syslog(LOG_ERR, "unable to parse Default %d", lineno);
+		if (parse_ebitmap(&state->group->def, &empty, tok) < 0) {
+			syslog(LOG_ERR, "unable to parse Default %d",
+			       state->lineno);
 			return -1;
 		}
-	} else if (group) {
-		if (add_word(group, raw, tok) < 0) {
+	} else if (state->group) {
+		if (add_word(state->group, raw, tok) < 0) {
 			syslog(LOG_ERR,
 			       "unable to add base_classification on line %d",
-			       lineno);
+			       state->lineno);
 			return -1;
 		}
 	} else {
-		if (base_classification) {
-			if (add_base_classification(parser_domain, raw, tok) <
+		if (state->base_classification) {
+			if (add_base_classification(state->domain, raw, tok) <
 			    0) {
 				syslog(LOG_ERR,
 				       "unable to add base_classification on line %d",
-				       lineno);
+				       state->lineno);
 				return -1;
 			}
 		}
-		if (add_cache(parser_domain, raw, tok, BOTH_DIRECTIONS) < 0)
+		if (add_cache(state->domain, raw, tok, BOTH_DIRECTIONS) < 0)
 			return -1;
 	}
 	return 0;
 }
 
-int read_translations(const char *filename)
+int read_translations(const char *filename, process_trans_state *state)
 {
-	static unsigned int depth;
 	size_t size = 0;
 	char *buffer = NULL;
-	int rval = 0;
+	FILE *cfg = NULL;
+	int rval = -1;
+
+	int orig_lineno = state->lineno;
+	const char *orig_filename = state->filename;
+	unsigned int orig_depth = state->depth;
 
-	if (depth >= 32) {
+	if (state->depth >= 32) {
 		syslog(LOG_ERR, "%s: Include nesting too deep", filename);
-		return -1;
+		goto end;
 	}
 
+	state->lineno = 0;
+	state->filename = filename;
+
 	int fd = selinux_policy_open(filename, O_RDONLY);
 	if (fd < 0) {
 		syslog(LOG_ERR, "%s file open failed", filename);
-		return -1;
+		goto end;
 	}
 
-	FILE *cfg = fdopen(fd, "r");
+	cfg = fdopen(fd, "r");
 	if (!cfg) {
 		syslog(LOG_ERR, "%s file open failed", filename);
 		close(fd);
-		return -1;
+		goto end;
 	}
 
-	depth++;
+	state->depth++;
 	__fsetlocking(cfg, FSETLOCKING_BYCALLER);
 	while (getline(&buffer, &size, cfg) > 0) {
-		if (process_trans(buffer) < 0) {
+		if (process_trans(buffer, state) < 0) {
 			syslog(LOG_ERR, "%s file read failed", filename);
-			rval = -1;
-			break;
+			goto end;
 		}
 	}
+
+	rval = 0;
+
+end:
 	free(buffer);
-	fclose(cfg);
-	depth--;
+
+	if (cfg)
+		fclose(cfg);
+
+	state->depth = orig_depth;
+	state->lineno = orig_lineno;
+	state->filename = orig_filename;
+
 	return rval;
 }
 
@@ -950,7 +976,12 @@ int init_translations(void)
 	if (is_selinux_mls_enabled() <= 0)
 		return -1;
 
-	return (read_translations(selinux_translations_path()));
+	process_trans_state state = { 0 };
+
+	if (read_translations(selinux_translations_path(), &state))
+		return -1;
+
+	return 0;
 }
 
 static char *extract_range(const char *incon)
@@ -2212,11 +2243,6 @@ int untrans_context(const char *incon, char **rcon)
 
 void finish_context_translations(void)
 {
-	parser_domain = NULL;
-	group = NULL;
-	base_classification = 0;
-	lineno = 0;
-
 	while (domains) {
 		domain_t *next = domains->next;
 		destroy_domain(domains);
@@ -2232,4 +2258,5 @@ void finish_context_translations(void)
 		destroy_cat_constraint(&cat_constraints, cat_constraints);
 		cat_constraints = next;
 	}
+	maxbit = 0;
 }
-- 
2.56.1.windows.2

