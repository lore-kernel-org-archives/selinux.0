Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540486;
	b=L6LnQHZeKEUrm1bTC+3nq+f4A6KVlvg2758ylg/N3ZB/MR2TxkJTnHGoMb1QCYw1U3Pa
	 HWF9Gnw8a7UnVxDjHl5xuzoufLLh8x6HPH17NWsE8aQUPdOhLAzc92v+Qz1JtdHDPwpA1
	 t95Bq0De8n37LJ2NKAr31cR5abg0TCFbZzpK3XzdowS8YSqYNZttQWlT8VltiFRhlICLx
	 9BevRTJoI+blsNywvqJ/jU3a7qUbBUWXwhf8WBqJWLaV+qhnDmNYiGBTqSqjN6OMdDFNF
	 tc5mE8SeoyudkbvCoghFbQ7bgkjoGRxeSE5J8mOm7elvYxHYiDPEfYLXWBhWGqzEAnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540486;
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
	bh=QY8ASIA14yQTnyDTrtW2w969KZBOB8f07orLO4PF2kY=;
	b=5odU6BFKcsB0/+oO8iyZBdUuXDo4XLdEJeS1lz8+yCcx0EkW8TqQzDhCf3QUBPb0qpvC
	 ia5C9BtUIR0YN9pp/LFhpIuYCXsIl5jo84tRcvB9M8QjaMZSG9HUJoni3SA+tiWbTuQtq
	 VH8NZwmXobge+1otbLdysllWL9t5w0c6hGFd7KiG+V0F0P/Qh0z7QgNS8zPihDLAf8+2h
	 ATwr6Lbb5HnGDi5M9hWYfOWeYahaAsP+H4zzxZ2ixdF3w+QfL60cc62I5iHb3Lah+aeJ/
	 biuU55RHKEE4cvZI81Ci+xZFpQ6CA0Hp2CUWe+VTK0vWKfn+zfejRcA6bE3jVBwoRHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=dGraOv2w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.78
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0078.outbound.protection.office365.us [23.103.208.78])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE004606A329
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE004606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=dGraOv2w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=J2k2o1SGMAtIkYUdjSaHwmGnc+DO9Z1SR86F1TmQJ33z12T8Il8UGAJL2uT5feC7BwpCKn0Zief/J+xrY8OHntchthGg2h9uu/lSaKWd1WoU1dCwCmmDdb6HASwh2vCdILTeUs0S77WLp3Wifb0hQSpJ91Newc31nkfiw7PFg0YiPaefNpO6rMKHuhJi5w2432kIIG1OEVoTtVdOw/+C/81n914Ik03WbA7AzgA4DZeJvIyrMCbL9/arXpepO6H+1fV2Tkn6j9WIDnH3ke5OBBpBNPCZpdSdG1obcm5XL5zifHOE/5H04DYhe0ZLX5vl4jE8+fDf6818XwgqTSN1lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QY8ASIA14yQTnyDTrtW2w969KZBOB8f07orLO4PF2kY=;
 b=bKi6aOmxvEQi9VH9/OZAmZsTgGywAgJ9Cpt5ovalwHB51XlS/VZ/vxUspz/BgyRWFoJNQWugMM96OD6hPKbNnULIxO96XNeO89ti1ofNhAmax5s0iDfmBhUekI11J6b/M39Mn8ZVg/qhM9OuqaR0gMHimhGPdS6PcqVHyZ2egz8qn5vS6axVuIqmxnT60aHDkNOqMECNVZ55tNnQI5a1TmKoaKb5kUorsZl8qHEwzZBfNU2kRaCF9TCWNl4ck0OMoy3IPaOG2yodMUT8rrrDa12IHvsV815k6Ec/ckPiQQgPNH8p/B8pxtcxVux/awwkqWTCY5UyIszH8uufcOmbHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QY8ASIA14yQTnyDTrtW2w969KZBOB8f07orLO4PF2kY=;
 b=dGraOv2w0tlYyBx40hpYdLMG+ocV0bmsMllRjJNR4ZK1vCiTG/4gL3+uNewiR15nbs1wfxXjQLqur15ynqQTh45y9yvBrkkJ1SiWo7XYCdHrboSq4lQb6u9YybsUa8J26w5wHwnbvhIIZy4MBwF6ieId+xuf/ofBm33F0H/uuNyqAQ2ODGhfDzCdoIk+EwEs81Z6MIL5OOVwUFJuah6QjJDz4gARYBYUOLH/CwZMSTdaxR0mrIc/1rAVKoY0shjC7lX0YB3Iyvk+uRgn8ZGbZKXfVOhSrDffvCYXaBG0TskVEKpBVw4IBfEv/buTIjvmYkO9jXr52aOThUun2UvdmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BN0P110MB1658.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:185::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 20:47:57 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 20:47:57 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 1/5] mcstrans: Update parsing of setrans.conf to use stack allocated state
Date: Thu, 17 Dec 2026 15:47:49 -0500
Message-ID: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH1P110CA0019.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:14e::35) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|BN0P110MB1658:EE_
X-MS-Office365-Filtering-Correlation-Id: a67d6a2d-8abd-40e6-8ad2-08df5c7f0806
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|1800799024|23010399003|366016|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|18002099003|55112099003|261022075727099003|56012099006|261009223027099003|3023799007|10067099003|38350700014|6133799003;
X-Microsoft-Antispam-Message-Info:
	YCEcQGq8P0ian7cMYKXu8wMliTMCuDbvXiTpyegGT9xfBmbSJ17IYxW/L57sRfO9FQ1Uv+EM0SXNixzS3Aol2BHc7pfAm/+cwnfkccOjmnNAcbafhJqe5wataWwUqrHzIV3nKgyPTlNEkAm93jP8O4eImKbR+cgzvML4m2FzkFwEQj2NDLZkEKXuZJVKmTJyCkJQIaSDB+D0In4qz3bJ+1YR3iJ1OioDXjvV6H2nEn5equAd28BpOexToypJRu+eXsH218pCA6M5yokd5BF239qOEQXOfJY1LKQOd3Ibe92n0q4132fJErz8hXbRSfXssX4jxzHddZNBb/fi1UsPeYWBTWFWId+QCEjLNaoKixo41BhjDG9/un4T22ieB0fqZovMY4HrPCAg2Yf6Pbq3Djp146QZptDa8himtEA+MC8zVdURvHNyCI/bOCSh2uuBspQITkOCSZhQSFUW63nzptKiujZ1cAmSwoWw3shr9Q2+8civit6l1LWovuYlNSx7rIw/rfLQHfpiPXK6odQvd9B7AJcenBy0akzdAGM3UW0P+X/qXoFOzJeCNeV9x6wjlQMZXCPzL6NhZ7NK2FMxy3DkYc09y0ahpRBIIfxrx1UIjSzvSPUlGZpXnOkMsbeX4wwzLgAhNC+3/QuQHwAks7jO0QM2DAp1lOgxUPfJBKoJ4waBapFTHaO+Kto0GcZnnqGngKrtxnbrEqe83oyYo0f56EHMQvL6uImhOVgC9SM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(1800799024)(23010399003)(366016)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(18002099003)(55112099003)(261022075727099003)(56012099006)(261009223027099003)(3023799007)(10067099003)(38350700014)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vJuQkp848lQ6aEykTQQNHC2lKrRk8v+oPcUsFxPTjtJHP6SB/guJotFfiFh/?=
 =?us-ascii?Q?8PQ6u36zn3I2su1VYY/rWp+60v3B7dfVcuSLtyL8AyU5lNxqz1g8TTRKEu1l?=
 =?us-ascii?Q?2G/DgpQ9PsNMS45XSuDMRqpZ34MFQ7MCGzqGNEQlR3EyGwUoNnKFtWthT2OD?=
 =?us-ascii?Q?Q8bMGvFag9lQ4iIItipKZvPIeI+yvYAKVQFZ8p+WhzCqH3uRdFUpXDrQJmFv?=
 =?us-ascii?Q?OIT63cvotsWXNOdp5HmUkbcWdbyEhK0TOq468UwBWQpqTRcGT2FajHuiiDsQ?=
 =?us-ascii?Q?1S8w+AMtiRf95vaUXj2iwCPGYbgHYfkjJsNhM8wNi0KIt7Ql+Cp4AjWAD73y?=
 =?us-ascii?Q?z5JOvuasSNd1HcoWSTGFv4ak9nY7D8Uy0/zt3Ax3bZN0iB9p0WaJfznwvd64?=
 =?us-ascii?Q?9n/Z0GpRNOFTU/WvM+YN5xEO1vk90Ya7nBPeghonAGc4TsKKGyv/tWcP6jj6?=
 =?us-ascii?Q?tOt7y6Ws6DrUIH1yZapV1ziMurquil7dmbsJxHlRI/8rhYdKidM1rlQBADb6?=
 =?us-ascii?Q?01LySBid2JGIOwtnHDo7Nk213OGwqZBlneDPO2SGADxIUhjnLKwetXxUuwTL?=
 =?us-ascii?Q?omyimQTC1+V938Rcp8/L9bV5nofPrmfeixjc/VdmWyb9yBk2W6RNBnRazlIO?=
 =?us-ascii?Q?yePhqWR4cuH8f+V38TQ4cFsqPWe89Yv9sipwivUTQibBPgMc5DGZe6MUzYx6?=
 =?us-ascii?Q?hxNXHWn1NViTIwgvfaLdI/ERxOynK+6/e+zmOSsGA8yXNt7W20nFoA11qnrl?=
 =?us-ascii?Q?MCmkQPHDaOD/PuF/uTiUq4kGXAP+HhRDiTgEbJb49Wm8SbMcf/HhrowpUuT8?=
 =?us-ascii?Q?1SUzC9dl/yT44NDUhe026HG5yvca1lnNjQNVTHKXkc9uISSx1hEiPAc/yOMJ?=
 =?us-ascii?Q?s1KplFnczD6D+eLX7PzpkcLHsqYoscHLMjj3QcGxumIAeB9zYMKtRZT7Kgmq?=
 =?us-ascii?Q?JtdFlTpNnGqUB6nUDs8cDtnznxaK1cgSWdTrMwIpPzbre6r1gWNr9+VzAqId?=
 =?us-ascii?Q?yRASWu2ancX+CkdNj3WK2suNUJosMPai/ijhSs+eR4zXhucBEJlv38wDkOVI?=
 =?us-ascii?Q?4ImmPzYN/HhtRflxgAusvzHI4yS122NchJyXU2YBg7cZvU+OcSDBB9960Gyv?=
 =?us-ascii?Q?MV/db3Zllx2FsQI7lviyr6YIu9qvEna1oV9gT7IW2YKl4/9xjqvG1ml2etoH?=
 =?us-ascii?Q?6YGUuU3yUNhxtyTaIuR4plZN53p0c7W4zDWYVu2baOt5j/aIBrMdAdzGOtce?=
 =?us-ascii?Q?Y0RsXuCD8ceEf2yqslNAP/+cN/vYobw9HicDSKjEjcYKcFzxaQF1YF9gQhtl?=
 =?us-ascii?Q?/89RnTKr273mbFmcWB1fIM+LF+yqEubXsBzUrOCOX2uAz1vusFuoJhrGTTtX?=
 =?us-ascii?Q?i4ELODSzbywfV6JuOPFLT49pgmpIyNft939RhiU3iQOYufJdS1689b1+HjRz?=
 =?us-ascii?Q?Hdeo6958bvVpdViqniSBS1QCqXLSTelMhUyrYfNSSmBGnSenmaYh7U6Bb8Z3?=
 =?us-ascii?Q?WtZI8n2HJ+06sGxe43yyP8DxoC7jOxeRbnBQBrjv+u7X3J75vep7FKN4DKRA?=
 =?us-ascii?Q?GAga2wCEOcpqajrsD7odbtz9ElQLRIdrji1tkkoPQasovgqjs6B3NJmcSxrr?=
 =?us-ascii?Q?GtXfi15qb2vN5HexMu66aObq0rqqsqcLZXazZxyK2CI/SEZ002C2yWy2qFma?=
 =?us-ascii?Q?LCPmWDl0eQgVx5upQ2WbwjvKTiY=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a67d6a2d-8abd-40e6-8ad2-08df5c7f0806
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:57.7633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB1658

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Replace the static global variables used to parse setrans.conf with a
stack allocated state variable, removing the need to explicit reset the
parse state in finish context translation.

We also take this oppurunity to address to other issues:

1) Correctly report line numbers for configs that utilize include
   statements.
2) Reset maxbit between config loads. This causes no behavioural
   changes, as a too large maxbit does not cause correctness issues, but
   is good hygiene, and may improve performance if the new config
   requires significantly fewer categories.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 157 ++++++++++++++++++++++++----------------
 1 file changed, 96 insertions(+), 61 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 723aadca..e9f3b612 100644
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
 
@@ -850,98 +859,123 @@ static int process_trans(char *buffer)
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
+	errno = 0;
 	while (getline(&buffer, &size, cfg) > 0) {
-		if (process_trans(buffer) < 0) {
+		if (process_trans(buffer, state) < 0) {
 			syslog(LOG_ERR, "%s file read failed", filename);
-			rval = -1;
-			break;
+			goto end;
 		}
+		errno = 0;
+	}
+
+	if (!feof(cfg)) {
+		syslog(LOG_ERR, "%s file read failed: %s", filename,
+		       strerror(errno));
+		goto end;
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
 
@@ -950,7 +984,12 @@ int init_translations(void)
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
@@ -2212,11 +2251,6 @@ int untrans_context(const char *incon, char **rcon)
 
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
@@ -2232,4 +2266,5 @@ void finish_context_translations(void)
 		destroy_cat_constraint(&cat_constraints, cat_constraints);
 		cat_constraints = next;
 	}
+	maxbit = 0;
 }
-- 
2.56.1.windows.2

