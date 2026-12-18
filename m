Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614411;
	b=OJdXWYxs9+Qk+IOmlxb922pW0QSpbqqzjJpzfS6MqPMaUqn3TzhGGq6s2au/eBD5OKbj
	 IlbYxATzVCwQSIx8ijFkg5gsxhk+aNyT1ZCEm642UIi9qTBmuVbbAhX86rdRVHeC+GsMQ
	 2LPBF2K2k9jxfq7ND7iMwtdvUvIP3b/JQMraAfT2P0Fx7MSq2aiAQRJ5RVVqoSRJUEFq1
	 Fi7BtIBJ1pmv5WGXnsipav/oYQoMcLF1WmYiFUUoNXSNBhoRVPMUoa0uJWPMjPgm5lC70
	 Xtk4PBjXnZkJ7SaZrAjy3hYX2cewnMt5qwnqdbj6e7pZwJhe7bTJ7M0/c/q0NlatxHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614411;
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
	bh=pBj6/PN9UylClnBwm8WU2aH24eVgfrs86eJOUKYHIyw=;
	b=4yTIiXE9RY9gDd/RFK+SEr7tFASKJE/M0dC9dfWYUyzdX1v2+Cb0iIfDyExImo3jvIcO
	 jfoZmxzBndkd8HOUNaU+jfX9avQpV4rAmngefPafxSaKAeA0fWTwWmSMnpkLVoX7gy1LY
	 qAzXZe55v4M5+8l83nCC/MP1gaIBObDpsDRv+jee3oCl4WJ0jsJnvCwhInuW+lMzjH+WU
	 6avUztUwEVLMiQwANSAdlGEL8mtgh9yBf+M0mdM9S83XA4HF8VFCh1tLgkfH4r6EpboER
	 9dWmALONdArLFT3sThXmBjK/KoEf3It9HCyMMN894oXtenFeiLVMMQP+VPX2rJa1r6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QnYXcMg+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0047.outbound.protection.office365.us [23.103.208.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7014606A331
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7014606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QnYXcMg+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=MQTm6dcXPeOm1GRvRD6ig3xU7sThdLHzmnsEKl80A9LleeaLAPknvk2pToV/9b8Z1XAvJMjLhs7rW1AvnCQ3OjFXTFyf2lIiTy8n6BMqQxOIlqIFumliOa86ZJoA5xtib3sVake+o7mwRmYFzZ7ChRpJFyprysT+VI2ZKBEeJMd93Axd/Ozowfr991BNYwHlmwkpK+NMJKDMrkojVxgeM/qBrTJ8CB/y7Jju/CcTURLBSeF6Vkg75N7OHzl+AiJqa30DTwyk4MI36VfH64pV4e15aDJM9P18RjLK9y9mE/WKqazQDhyvIFMl1BvuYY/N8PFNUintqsphGghniMxEVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pBj6/PN9UylClnBwm8WU2aH24eVgfrs86eJOUKYHIyw=;
 b=eQrm2/2EDVkpNv2dAKjmQ22SouXLLL3DVHU2nhx2Rlmrbzm/gKLpF2HquOBfe4p0ZpLSpTF+eRp/82pp3JhfVFa2mGaMXh4+NQLqx9+2QsPENjs7JqEnNnTaaNj2GA5pxL5HNMLrm2l6yDwtAGTeFWE+DlRTVMuNbJ2WOfRrtaheC7wKHiBgOuzh1GYJLp89tMMK5veTdFoLrWfHQP/Sy6FwDf8/HGCyOZab0sldiH5LzbzGdtS7w8S8/eyS8Y5EAoG9omZTWdqbKmgYEf1XjqSrs7ki3y5U5AYGhzR059M1vCMWq2zfmfLmraYkAJiXSwZZddzru1ECmHB+tC1ABA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pBj6/PN9UylClnBwm8WU2aH24eVgfrs86eJOUKYHIyw=;
 b=QnYXcMg+c8wNms6dpoPABpl7thVdC+PeZKw1s5a6zVDYUA/k4+QpVrewlWNoyXIfx/q5JYgz2XUzaUflDdGyLjmHt7ltSGk8uofTYQe+RwudcPhgCQJVdgCYkItJnER281t27TqSIRokugU+RLqth3IWt9Pl6lgUdKi9p2BYsl5M/r2X6fVmeDdh1qPUN7DM2P+KsKIAm4MM3lLOmQY9FWOVDPFclYEb7HuVVQHsSdXKEPs27X16NqSel0gRsrt7uu7LnoO6zTUfmHxMyzBU/NWEgf2oTzjLTS+O+ELgDGVeKkZfHDbbQd8GTYVQaGzvx3NXDEJixY8E+T5HkApG8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by PH3P110MB1859.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Fri, 18 Dec
 2026 17:20:00 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:00 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v4 userspace 3/5] mcstrans: Report filename during config parse errors
Date: Fri, 18 Dec 2026 12:19:42 -0500
Message-ID: <20261218171945.1611-3-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0063.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1b6::28) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|PH3P110MB1859:EE_
X-MS-Office365-Filtering-Correlation-Id: fe6f999c-86c6-4621-9551-08df5d2b2560
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|38350700014|56012099006|22082099003|18002099003|6133799003|55112099003|3023799007|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|10067099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	xpENLu+BZ0206/j79YtP73TpJsY8vjUZVJ4/5XQ9XjEhm7K2o0GCLHKlB8RWEB23LNxT8PpzQuIUx4w9ynPRi1ucA741aREHR+Yfnqt3MpHC9Z3jEFEC424rnNBLmyihoOmdOkIfs3klEimsiNHaF/KNcThv4jwZiz0AhJ9Di0y2sx7S6w4QNmzCXet8TrT3mMJFU+6YUWw3ai9KYlO6aOcwSSGkSIDGz4q9DYQJRF6bZg6bJn1q0b+Ih2PMavzJk+hOaF50YP0iDzSNpUFhBuo7rtg5uK2u0XFK6qE1cx8k5GtFWEnYJEWPb0KMQ2F6/j2E9U0CfMkdhKrrp3TH749PHUCsR/gTrwoBRv+hi0nslsabzqMf4KM45nRfMkcbhkpN05g9a2u3mM2zOIdr47Y1Fde/nWkyYJ6mqj6Xl/zC9XYMHW8yXOr02e6iKdFnBtCtaHGhrZNGjJqdXIz6hhRapSpG1yuWUg4US/IhWH0GQitoVWAl4l2XQTZmt2M/0u9JZ8iA8vXgMpzEsf8kbMcbBADlaooC3qljc4yCmA3iBsldPtuI+jU8s5uyIBHMJeu/2Vnt7vZiapxjWuzGuCBI6hNll/OT5HMWJUQgWXb8PvoImv9AlY+RDP7wMPAhZg5pwvBvWz47PcoBDSD0htuHY00Evo6bWGgVvEFyf+RPb3Ih6ST+SzNT6p9qOEGewGxTnMYm0GAjxN8SbYZ19g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(38350700014)(56012099006)(22082099003)(18002099003)(6133799003)(55112099003)(3023799007)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HVm4GT2TzQD9MxubqLE5eWRa6OJnboqxhslkxy7A9sFfVRcyd+vLN9VeipTG?=
 =?us-ascii?Q?X5NjUALybPpnBUZSCg/vZbE6KppwzRLsUDmGSO2Ode8DK+bhTxJcynCdhoAu?=
 =?us-ascii?Q?YsDzf3QzsihjC72gLKCUdmcbxGF3i5pkiPeTl3ucISaOrca4f2cbz57lRCZO?=
 =?us-ascii?Q?OB3CoTTlWxzkSyXFgNXOo53dsMmsXm0idTqA80Zcvo6e3fY5UYB8ybFSaMlI?=
 =?us-ascii?Q?l0drqQCwIz5kAOrCW1NjQqLPdoRGxJ0UXcm1vXSiwcZJcLx7JyGRMj1XNCK4?=
 =?us-ascii?Q?T83Fgm3LcY/Vp2bwU1QboP3Flg9fQE3T1S1cheShv4CL2UPxw6peO3Slp5J8?=
 =?us-ascii?Q?6bQ6D0pZ87S3BHcBN11j2Dx0jZAsl2lzK6wCQVY7HmzhWF03U4ZPq0sQorOd?=
 =?us-ascii?Q?YY/1b+ZoKa417P/TAImUmfcCSzOGIGb3kRlMqTFzsaJdhGiFN4VfJh80eObt?=
 =?us-ascii?Q?zO/XAXvXKPn3FF1iW4ad+d81+5wMjXnv/gM9qItzk5z3UG+7M8WzMAzEVmqs?=
 =?us-ascii?Q?mXfP/LImTJ6XOyh5UN63uAE4qcrTszHwuyJ3qw065rctoRmU6B/vm9ahaS6I?=
 =?us-ascii?Q?MDz7skEK7Ec1atAr6agGeAsqb8FROL6WiAlWTeveSuBMQXS4AvJgLMlVDQ3W?=
 =?us-ascii?Q?1Y/51kDU8xCVw3/AG6SV0u0Q+p5wid7vAO7Q/ikk5cuwjQRpotzLXE4c1ehf?=
 =?us-ascii?Q?F9LyuT3GVG5T0WbB5C2RPqQV/RgmQDWQNEqzgGSQ7NxVwG7xZA+vMsBAqjwK?=
 =?us-ascii?Q?2J+Su8gPjmBnsLw+ZePdh5GgZjinY2LlNtOJRwuw7BxgCwLAUwqLxgoZk90Y?=
 =?us-ascii?Q?XlSGPVDhqNB5P2h77WA5F1H31EJ+jVu/RRs7usvxgP0xK9M1WaVlb1+CMPFf?=
 =?us-ascii?Q?ZrXwU31NOLgPUFqhP54Un1J/lFFsl0OkyWOGQwaiT5hPDJ0HTkvjD4yqiNNO?=
 =?us-ascii?Q?1bA7zdViibuwahCd49GNQkJXp11cbP3Q8JAAinqz7Cp5FHP6KBXfTVGoKToE?=
 =?us-ascii?Q?NgqXNd9OHD8k+anZ0SCspRk4vvslVNCkxcMRdeyftkSQ//9HpnnoAr/QwIub?=
 =?us-ascii?Q?T4QLWFImLP/I3WrDXqIZr18fMTmmPFvzVKMBENYhCMRiYbwB+98QoNgi1lSz?=
 =?us-ascii?Q?YfjRQHeJOGAjCC9tFkPOwYQ7NDYgphtjNOjQ3a5NBwnx9w3B2BP8Cy6AlH6o?=
 =?us-ascii?Q?xf2WKCaiYkQfc0EZQMNpEuh35SjRCufF6gQotD7R+7swcIef4b2/21Tb3lZo?=
 =?us-ascii?Q?Pg2PJlIoq4GEapL1kUk70qej5ICvy3l3uYs01wRreTBNpCXaeGJ57C8l4SlM?=
 =?us-ascii?Q?ihU6aifPe+FJ7sYlgteQlBHes0bRjxDC7YRAjdWQO7ipcJkxDrFPSOkjlmuQ?=
 =?us-ascii?Q?YkNLYK3yIVhAbB2xcAHyQCKKlITy3t+adl/hynjg7P4joou31xJVHwqRD6vv?=
 =?us-ascii?Q?7ExSKgL44gLcC6pSmNpzbtOyyM1xoP1nojSkL402DdzPtJl6/P57C1IbHm9l?=
 =?us-ascii?Q?xLEsQszBQCQivtJpdRgFWN0CI0QTcNQsvSKZgOON6MtdyfnK4+p0O1vPYsMU?=
 =?us-ascii?Q?06KLxN2MaHMzGoWQbXoEuvzr4oyDGFhXMHqg7+8Bc3UAYAuDsEJ37KilblbR?=
 =?us-ascii?Q?2+a9HUyvUqTfF62wqU+Lxv5hj2bu/giqujD9wqrXu2tvjxnTnPaTLxow2LHa?=
 =?us-ascii?Q?JxPUKoDUITWZcCJ7UpwH8x0ytKY=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe6f999c-86c6-4621-9551-08df5d2b2560
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:00.3003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB1859

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config file supports includes, allowing a single config to
span multiple files. When reporting configuration errors, we now include
the filename in addition to the line number of the problem.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
Changes since v3:
- None

 mcstrans/src/mcstrans.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 7891c0c8..36f4cd60 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -796,8 +796,8 @@ static int process_trans(char *buffer, process_trans_state *state)
 
 	char *delim = strpbrk(buffer, "=!>");
 	if (!delim) {
-		syslog(LOG_ERR, "invalid line (no !, = or >) %d",
-		       state->lineno);
+		syslog(LOG_ERR, "%s:%d invalid line (no !, = or >)",
+		       state->filename, state->lineno);
 		return -1;
 	}
 
@@ -811,18 +811,25 @@ static int process_trans(char *buffer, process_trans_state *state)
 	tok = triml(tok, "\t ");
 
 	if (!*raw) {
-		syslog(LOG_ERR, "invalid line %d", state->lineno);
+		syslog(LOG_ERR, "%s:%d invalid line", state->filename,
+		       state->lineno);
 		return -1;
 	}
 
 	if (!*tok) {
-		syslog(LOG_ERR, "invalid line %d", state->lineno);
+		syslog(LOG_ERR, "%s:%d invalid line", state->filename,
+		       state->lineno);
 		return -1;
 	}
 
 	/* constraints have different syntax */
 	if (op == '!' || op == '>') {
-		return add_constraint(op, raw, tok);
+		if (add_constraint(op, raw, tok)) {
+			syslog(LOG_ERR, "%s:%d error processing constraint",
+			       state->filename, state->lineno);
+			return -1;
+		}
+		return 0;
 	}
 
 	if (!strcmp(raw, "Domain")) {
@@ -844,9 +851,8 @@ static int process_trans(char *buffer, process_trans_state *state)
 	    (!strcmp(raw, "Whitespace") || !strcmp(raw, "Join") ||
 	     !strcmp(raw, "Prefix") || !strcmp(raw, "Suffix") ||
 	     !strcmp(raw, "Default"))) {
-		syslog(LOG_ERR,
-		       "expected  ModifierGroup declaration on line %d",
-		       state->lineno);
+		syslog(LOG_ERR, "%s:%d expected  ModifierGroup declaration",
+		       state->filename, state->lineno);
 		return -1;
 	}
 
@@ -888,15 +894,14 @@ static int process_trans(char *buffer, process_trans_state *state)
 		ebitmap_t empty;
 		ebitmap_init(&empty);
 		if (parse_ebitmap(&state->group->def, &empty, tok) < 0) {
-			syslog(LOG_ERR, "unable to parse Default %d",
-			       state->lineno);
+			syslog(LOG_ERR, "%s:%d unable to parse Default",
+			       state->filename, state->lineno);
 			return -1;
 		}
 	} else if (state->group) {
 		if (add_word(state->group, raw, tok) < 0) {
-			syslog(LOG_ERR,
-			       "unable to add base_classification on line %d",
-			       state->lineno);
+			syslog(LOG_ERR, "%s:%d unable to add modifier word",
+			       state->filename, state->lineno);
 			return -1;
 		}
 	} else {
@@ -904,8 +909,8 @@ static int process_trans(char *buffer, process_trans_state *state)
 			if (add_base_classification(state->domain, raw, tok) <
 			    0) {
 				syslog(LOG_ERR,
-				       "unable to add base_classification on line %d",
-				       state->lineno);
+				       "%s:%d unable to add base_classification",
+				       state->filename, state->lineno);
 				return -1;
 			}
 		}
-- 
2.56.1.windows.2

