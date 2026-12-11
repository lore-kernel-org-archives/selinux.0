Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024465;
	b=pHoiUMleEHk2Ki95/F6SO1ri+NeoR6JDkO7WXjwDsP2QvSpXXON8IKtHXaE70OqeosP9
	 9yXiYjBZ8QodI/bxbWihqP3NXrRj6q0PTlQWsXRJawAc1U+QGZV+BIfDW3ZkoRcSzsbLW
	 jowud+J0hTF43hWixh8lLq/1Jt5TTbEZxAj8Yd6+RWtGm9chmW0qJSU51YLjO5L3NKEh5
	 FmusbXeJ69au956zoFru16SlQVzps9gDh2GegUWRvE1UIQqxV3NVR9iCS5V6oQNUOp2mb
	 Zq0p4kl1cSpONQI2YZAq+0bM6PHWq+BAcM1cT7Gb3RtEWimxkdSUrdyRyAmwJg9erIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024465;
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
	bh=SiwRneqOIJ85EPmBdCLx1uSeNv/ijQcfc8nsbI3xKaY=;
	b=un7H5f9bZz8EaPvRejJeE5nuSTE1nL9y/O8UtQZkySoqrcYTOPWjfAKEc9uJvOGX53KN
	 +5lQuj4/RLJ0OhPL8OY6xwOqfQ0r8M+lPjHIveHmCRs5Q8F6INoc0S+TRpo/0tb5y5zcr
	 AxolD/dI0a06xNzT71rZoc70b/Sc2xZ7LOwmkJ1Jptk/nZE9wmh3UBbMMHvEEAwJYq7MW
	 bkrSyslN3IbSqbMN1VdoJ3s+EfNiMmxbOC9RgKH7pT1cuPaYdSeq7zyI2xWsT9CUCzsCq
	 UjBvCJ1JdJPBXDg0DlA+Gu8OMdD04sE6bS0ni9LIiOpKvfD5dd3h9umGribDbzhv3+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=fBIN64hN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0075.outbound.protection.office365.us [23.103.208.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066AE606A325
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=fBIN64hN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=AB0XZlyWWM7+pzLLrvAaRB77Llt1kZvON0HDelYyoT9ejm55J2w6kBkTCApquY1S0Hm3Q3XSpqy+3KSSktRrDiT9VYAUZjCdZ7NQarBn18JkMqC+4JF7xyETdLNQjWacPml0dbHsK88wYntM+WfpegtjlBV9QBsMrhe5FqDHeIuygnw1MmDqxRXO1hGi0mm3fj88Sg+6nRe/Gh/9FshXXeoUMAVDnGUmo/JDGIegdHOP5d+zyZEe1alauJag5noeL4XCiGI/2GmxpMJuOuxesntMY1nVuIjyoYXMvDCdho2idz08XUZlJWL0CY5aQeI4SRQu6TJs5jD0DJyqgyPosQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SiwRneqOIJ85EPmBdCLx1uSeNv/ijQcfc8nsbI3xKaY=;
 b=Hc2dTcl6FT0a+qzizaTxRuXAHru5RsfcKQ/MX/P4mTmHc3zMVWkMBI3c1V4ZMIpRM3VmXpgZIZB8zY5eXgTYeeGGxXIL1Q2mHk+cHdr7p6RTl9/cBfa9kkkouQ3YCrNygsyWkRkW1vDkfPeVQaiX2R54ONZCBDFoey31NBn8f8HmeZTmgOfHf3bIny7Pc3TmUorN61+cCA8CdeQIC7CqHHLWzfyWejnEhvYx1NiCB1XvmKWXr4oBdynaHKYTd9x47DclS1i4jOBIfjHqWi03+gWyh2146i0Udn22th2EWoRxrE5RYlDgo8z8JHWwtmDGoiKRwWaLwrTSxc2Znhs0xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SiwRneqOIJ85EPmBdCLx1uSeNv/ijQcfc8nsbI3xKaY=;
 b=fBIN64hNLpRhiI/vo8z8g25k9RDtez4M0Uta6Fb1WLlGZ/C72MDUIFK6eQolUHg5jOccaMFwPd7jlEQ1WpJQ4b2eZqrl05FbvubyMDl5ZGtIZw1QdBIswbK75NTGUEWeMr5AhM8ubsHGMPCoXQxl6eQ9/j8YlCFeuVsWgbkQDM0ckLC6yT+jQtmJ00wl7LyjIHgED1AqkHFcZX9ddB9xMI67GpZhU6L/j8uNm9X5Yxs75in23Sl9p6TRf2nlX5Wo87K9bbCFvPCpcppKzXqgkovZsY8TqglODnCbcRHkxpzNqkPO21FBZ6MwIcJQvdwvHgjl16i97qInFsFf3qvG6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by PH3P110MB2101.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b0::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 21:27:36 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Fri, 11 Dec 2026
 21:27:36 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 3/5] mcstrans: Report filename during config parse errors
Date: Fri, 11 Dec 2026 16:27:11 -0500
Message-ID: <20261211212714.1174-4-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0059.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1cb::11) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 61e8d903-4397-4a65-b2f6-08df57cd9328
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|22082099003|38350700014|261021123027099003|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	COpgunP2w6FUHDytAHu2/v6bIq0LmgsqmWASoVJmv7IYzQQM+mxAikVM4M6Ly+WSMIdb72C5qwbmgrsq3WJHjeCU3QvJLcYwe0n/mWq/Pbu8HPlzSn8UWobL6SAQC6xxatw0cbK54bDo5r+AL2QjLccZa/VI7iIRbJQamOy7xdklwQoGNch9owLKvx0MTELEln4Rk+wus2MnV+P1AJi/VG6rP6suK9h6dkAGgls6N6w3jEMBWIj8eHbcmVMlmW0D+RzhTapo5lRk7iFMr3c52wMorwA1+JVTitUYqzUEZdroxrBLN93WyNo12sJ2pGvm/poArtpZhTTGsrHFSw8TOWqaidtwPZQROGz9EbSc2IuRdwkHPN8xntJBxiRCCSBhIAAWsqTwgsTHJqu1iEDth9PIyOeDVVU6Gpm3tXjZIPYaG/B+uR49O8ruO66WsoLJhwIs5vh3dIPmOH4ogLlj84mjj84IDOCIdOqn1it/8ApqAPWd35J0X4/cR9gL0s1xBW+LWEyrPboQ2JAFZ/AOLqVdmgujELOfCwRsn25jR4UqSQf6MNpo94eSifVkDcjuchPHu6fXfs4J7ahglV2V38xxXEbco6UBTxbEVJwrIELRwdqkjDIRdhMugsp253WfDXMQq6Mss7sEcrwan7Hdd+Mn7WaQ/HE/vTdY1ywKXvgPNh1ubO/tGB7Wk2WqFU5+pp/0bFpERwtyczIWD77oOHdDhRB6eTEpfZRmvOywfWo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(22082099003)(38350700014)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wMWCzdZvIY3QbbNQoHSxKMx2Jqh6fDTXv94iuxsMaczYIUi4F4isTeUD14sg?=
 =?us-ascii?Q?HvI3WC9tFuj3arhQh4sJG+yMJZK3QsuRlcBgcmxuCzlKXglnr0MIIRr0aB6F?=
 =?us-ascii?Q?HJwxgaxZHsvNujs7dGm/WfILdvKHpMPacGpPdnVtUDpFrYmVcrhWT5P7ERAm?=
 =?us-ascii?Q?ooE12dnHpfgZPe8iSKt/C37ba3D3ZDOPpyvFcKOaYKIAFzhTvaU/2JCEN2iu?=
 =?us-ascii?Q?7dHk+jbR+yiorUXeEgvT+bAwClqX0zgCqSAidMDLpjVINhwjCjrpwNeaeFW+?=
 =?us-ascii?Q?gNt0UHTYShETCZZMrqvcpVX02sP9YXLumvJslq+5k+PoTFpmjsfC0x1zEdCd?=
 =?us-ascii?Q?JsUZVmEnidy/lmwIULSMSPEi4dCqxLEeVCVIWxfXyagPBqdJekbe4iVG8Zgm?=
 =?us-ascii?Q?52GeQV2SUdjyYifHm3cvxeCKao6rjnHZX//6b56yOGPpJmcRHJoO3RgDeYKN?=
 =?us-ascii?Q?6uOnPPTfqDCM4GdAhvNj1eHEVoI9OzisbC5SYH1HdpUM2HeEJ+XMoEd5H2ZW?=
 =?us-ascii?Q?TYg/KAnLcEvNLuYXJEd5WuxCoHMn7L/699uvxAawLJiYaGHjkhoBeC2p4Aj6?=
 =?us-ascii?Q?5UzcFhRxUDrvNH3qi8zT/J/gvhmV1W+7M5b5/6m6iZyWm9eHxXcIjihyig0F?=
 =?us-ascii?Q?kafuusMxDmsvlvG+YjUDRDBFKOcO/JqYLPV7dc0bMsfcZC/b7WGT22DpVTMY?=
 =?us-ascii?Q?CcPRHERmG6TEjFk9o/PZcTzX/OGge9N++ChOTlvpQ/VHgX2aXWn+7LsjlFs0?=
 =?us-ascii?Q?VmHSXoyV+J2N9otJ3MwMxHcyzYOipKUP7A+vSMRa/1SAW8evmUOVVKEncy0O?=
 =?us-ascii?Q?RNPl98GWcTAX3aS0V3DV8kwfC5tbVgIS2fYoOaBYWX0AT1cj+u4vuv7NFdLV?=
 =?us-ascii?Q?RgEn8WmXizlixstlbNei9mSHNgKeOmH49qaVs3b9Mf2G20ab2ZFmWcokPGVc?=
 =?us-ascii?Q?MMwuZwMi+TN2FqmoQiUpg2v+pTzOwi+AXyst4shPLC5vPqA+4Q9KRIvXHkuL?=
 =?us-ascii?Q?srb8CxbE3uH/dIAfR4wMRVcEJIFLrEBeqmKhqBAFgP67zhaf6FR1BBarYOnn?=
 =?us-ascii?Q?QspTmb/PwnTZinU6oa4xHmDQfRpVixVwugOsUXHw5BpdfBmLHNIz6TJOm13L?=
 =?us-ascii?Q?v/L1rg8N7PkwtgV+xoqzFFWS1YUkrX+2JbYZ1C8Xb1d9r8q5i0RPk51mpxhk?=
 =?us-ascii?Q?c48EbLCfof9W2WYmhQ6K5jlv53mF+Mbl1I1iDz/sRxN1LfHUQE/hZjNkotsp?=
 =?us-ascii?Q?M/8AgnI1h6bLJ0DUnJ/nwpV7B3GpXssAdwSKRzxGKAmNb7PXVtiHx/Q7ZIEq?=
 =?us-ascii?Q?b/2gYgmmPvVN7mIPudDM2k6ExvmcP5I7v15/MZKa3w848jZLyB+46mHj+Tuv?=
 =?us-ascii?Q?7PoeTRZEl6zFAemRbfkoZ6UDWj3kRZZ6JzCwVMKKcYgPCHsJjCghKrY5VuVC?=
 =?us-ascii?Q?VUGc/Fh30mTTaDS5ZLLouZ8Bh0Psc+GJCkbI23sbyvHUMr8om6+tAe8qicE/?=
 =?us-ascii?Q?xHQbYc+skCJ2NJ/IryxmkBU8kYhh/Qp463VUfE87QcbM5sBulswPcxvEYIMi?=
 =?us-ascii?Q?gcHKj2XZohRFd6cZBz3cyxPBam+GEVEyQEoD/OIQAco9K777XyILQd/8OaYc?=
 =?us-ascii?Q?JTWqJxuvXbm15Xsoy26l6y7zpUOtHgveOtiY5KISmWT0tuP/GUfMWC1E8bMF?=
 =?us-ascii?Q?OEYYzlxwlaVaq46WU1OElLI3eeU=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61e8d903-4397-4a65-b2f6-08df57cd9328
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:35.9865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config file supports includes, allowing a single config to
span multiple files. When reporting configuration errors, we now include
the filename in addition to the line number of the problem.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 894c5cc9..adef0b1a 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -818,7 +818,8 @@ static int process_trans(char *buffer, process_trans_state *state)
 
 	char *delim = strpbrk(buffer, "=!>");
 	if (!delim) {
-		syslog(LOG_ERR, "invalid line (no !, = or >) %d", state->lineno);
+		syslog(LOG_ERR, "%s:%d invalid line (no !, = or >)",
+		       state->filename, state->lineno);
 		return -1;
 	}
 
@@ -832,12 +833,14 @@ static int process_trans(char *buffer, process_trans_state *state)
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
 
@@ -865,9 +868,8 @@ static int process_trans(char *buffer, process_trans_state *state)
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
 
@@ -909,14 +911,15 @@ static int process_trans(char *buffer, process_trans_state *state)
 		ebitmap_t empty;
 		ebitmap_init(&empty);
 		if (parse_ebitmap(&state->group->def, &empty, tok) < 0) {
-			syslog(LOG_ERR, "unable to parse Default %d", state->lineno);
+			syslog(LOG_ERR, "%s:%d unable to parse Default",
+			       state->filename, state->lineno);
 			return -1;
 		}
 	} else if (state->group) {
 		if (add_word(state->group, raw, tok) < 0) {
 			syslog(LOG_ERR,
-			       "unable to add base_classification on line %d",
-			       state->lineno);
+			       "%s:%d unable to add base_classification",
+			       state->filename, state->lineno);
 			return -1;
 		}
 	} else {
@@ -924,8 +927,8 @@ static int process_trans(char *buffer, process_trans_state *state)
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

