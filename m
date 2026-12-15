Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368018;
	b=A95j223MBi1TKwnL8T+I5rlrTaklN/0uXNyXCmiw5E5FE//dkPX5jNlbNLRMFyh3BcQ2
	 WnjcmUASfBo/C4pWR7AFEPd7unL+C/iiGZeKmB12oow556ils/Hpsgtxzmk1OrHOfsEkr
	 RXxFaLt/KCyaynqllqJCN5Pnnl1annuEkpa6Fo9h21fJXT8cGcwkemcd+mW8EIkutwXq5
	 SjkvmhFRxIlei9Y1cpnAmzybM3vFWgekAoShiMohvXx+5HEB2EirULDkBJNQhuwAOr2w5
	 txJEVhl4y56luPqvYPMBL1rnRtqmquUhcCczDqR8CjpKOjhPhiLge0k9ppaDlk85DMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368018;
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
	bh=dvGIs525OYZd7rnNMNOprNoTqh8II7xpOKdwFvNytgA=;
	b=37NRusIdU3yD8W4wnHEl/gU2gUZ9ZbjuTIpf/kwGSeLrJjrFrrfIi3h6Syex8uQ/oNcg
	 Y0GqbJaubjveSOIdHOZRAKQWJUuWRMGCu3SZA9MsXhtN3PyGQe0yQ0VMjbEJEPkvTszAP
	 QMwRKaQiYCFrgEQbQG2iVL3nHQOWQ4oRtcv1zVz8KYNoXxvWk5n+41/82KqgjtPd/GbgT
	 Uz1vwWeGclPql1jqTfKLTadEpd0NLPPHlf3/UFd+qyi7I3LI0Y+KYuDNMmZc03waxE2OA
	 wH9n1Wb53b/Qh8MUSoRNA31xqGCLQpApIuw6YgHc3wo3UeaAJfXcGQptvB06ijP2aYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=RsDtCsMk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0079.outbound.protection.office365.us [23.103.208.79])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D99606A6A0
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D99606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=RsDtCsMk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=s8Pfg1tbjB1n1dHPTxDVLRJhAnsjXy7+m+Ti9wXg3bIRDSGolPlebX98aA31ryANVMbZGb//2tLYDQYqK3JDe2Qrwl2iZa4fxmkmhtV46tjejqmjHi6Wb3L2i6+N77N6ZPWxKcLQbtYk5Cy7mnEXAQHaAnjjeTXiy4d8OOQiDvFmcC1SP3/nkMWzNRvmq9/3NbhxPyDIwNOoPl5OeN66wPZOJmSMI+n6ANCuHVFMMRTribDfX3pmPpL/3I2IRA5Rcs5XCm6sBxy36qfiVQ+VTkSX+qj7gcuWTqmOuh2XfdfUJIoTPner5FzirfdDkMmwnIj2Z4+qcAk6Vw6mKlCLbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dvGIs525OYZd7rnNMNOprNoTqh8II7xpOKdwFvNytgA=;
 b=FfHWGiUteBnPXOA4ucoHEYtERP/MX5JcuA50TKpOsQyA9C/vhiWKXauFSkL4zdDm6qr+j+xFy6j0CokSmZg/RN6DazmS8/WthzhHczAOkE3k/gEJa+aUguSOM3PZNednsfr7F0blbPhexHqXu85FfxPbLnzOvznp4YwGWRj7Td4jAJuv3vLGSjOXrS9H+qKuYT+FCmjzPCY/ljqhJaM33oSgM8UZC663asfTogol8Z8uj7HGy9tArZ1owjHAeHR+UctGazqkhkH9opWn1r4dBfFI17L/m1X7CYmzoN1SAU+yeKIXgR/dBEXxrPsZ/erTASxlZHW/kMerpyBW5JVokg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dvGIs525OYZd7rnNMNOprNoTqh8II7xpOKdwFvNytgA=;
 b=RsDtCsMkJHeUFxNTs9eCH3LuYzyHxXfKhcMRerOT15YlnessIFNYZaD5RBy/CYFbl1Xdu6baoVLLqjc3SY4mMihw5AsDRRM+5YGoQVY3UjlMEiohrGXzRwgn0AaW4g9JXQunc6aG+0AEj79vEAD8FPwu1665bhZbbd7dbbFjZY/Zf2mgLguN05NnBqMIfMTp7UZLItO/kR5eiWdIdhwGW7rA+Ti1JySZ+zLz9lJ44QgKXJg7Nxe80+sUibI39I1bh+8OUkYoy7C4Z9lTbxntnJT9qkoogwlhDV35p1huTe9Lh7CfFKT35OllBxfxeh6cVTNJmZO0I+fLSVAA+VpHRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BNYP110MB3075.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1f7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 20:53:24 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Tue, 15 Dec 2026
 20:53:24 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v2 userspace 3/5] mcstrans: Report filename during config parse errors
Date: Tue, 15 Dec 2026 15:53:15 -0500
Message-ID: <20261215205317.462-3-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN2P110CA0016.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:163::20) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 4d672be9-cc31-41d7-449e-08df5aed7616
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|366016|1800799024|56012099006|6133799003|55112099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	hSXcmol/3xBfspEuREfobnMlb/3jSNlUC2hgSiJyZ2YAZKmexdTbkI5QCR6DOgMH3Ab7ig+TXQTwH2vbmraBvUEeoPaYy2iJKbxWqXENW1qtrCEste+9AQ7VBaJLH2P2+LlWlGZ3+bbYnAe67kdWufjBZgKvhHVUOlngq64aZG9CbdWGrVZnlcZig1M5vI62bK2aLF75O1um3+z8zoRlmKV19O2rQfUiVjUF/+PGyL1l2dXZKaGK7k7te15NTfWWvJMUng48tQSvzj2cMSl6zAcnz73LIHA5Cpjae72u31r+NdbG97B2lbrB8siAgTKVExGklKZ6RZk1Ys37Dt6ufA2LAb8Bqtp722uq7+7x6Za1b4HAcpNw7e28gXyXl3R0dxe9j51Y/MoZfiayOBg06IVVp1khG/EdEKT+4C89rtyNWmsh9ZgEd9klBYpgCufvoZgMzzhIJVkm+Y8+a2FdO1tJpqYlSXtuJxkSO5aS+nEnMep/dHpaViWDLPpVzzFXk7jZvsKpyJ55crnudHrzgHwVv2Sj/KvRo6OBPGsWJ5IwyUbaXhzocxApEanGE9GOxmePlEQQAIAvMvkyEJ1YEqQV/2e0RnyUgSWZNoa0XxzC1HSRyPrH4p/58eLbS7W4xgUKrpaonFH9F3gVW2iulHe1cwZEHCkrVOWVCOtPyIdxbW1wvAwJJDbvrRqLp3ge1UpVHQDBhlph9ajE/MFEFg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(1800799024)(56012099006)(6133799003)(55112099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dmwqId8J82nYMqIgEqcewVq8lwpbirwXEDXdPdM7TOhyVRiETPQwzUmX5wqS?=
 =?us-ascii?Q?lf35o+aqirxRXkdnbyQ4De8jPl3EyMUrVJ17T8XIiAThZAr+M/Nlg64xdolC?=
 =?us-ascii?Q?Lng4ZYpO5+7PXnRlwx3vAcibHepeL97LCqh2KXi69asBO2u/aBx8L/bctYp6?=
 =?us-ascii?Q?RfSDP+qt/VU/IDwyKUTSdPG/SI6n2VRwNcgvKeL5CJxG1sNmMCOK3QZ+Qn7q?=
 =?us-ascii?Q?0qHhI0KXe3mne/SjScVPCfr3gMmJt21qUkspL1Hayl4TmwcDmo268mUvRiQ5?=
 =?us-ascii?Q?T67+lKdEl1iSfaaDjON/X8KLFDgQHVURwAHlK2FoPptAIWBmiryo6cFzr308?=
 =?us-ascii?Q?+WqIJEYpIfMqcCPLVCCsfkeTVYBB6IczJZNKUivhPs2uiG9XzI3dkoSBsUcP?=
 =?us-ascii?Q?39uZ1ImASRFKe65/Lo6bWuBo+VVWBItinorZQdWfIAxzIcLORVHNPSRirKJm?=
 =?us-ascii?Q?bVirlg8h0u7+r2UytCIoYxm+DvjSPscl3DMIY+K6zCvMwMEJlY5WpdwOytjW?=
 =?us-ascii?Q?xAcYq3Pc0NKmbpOsYQYSlImvNZl0LozoC9H9AP7V079/Aj7eNg5zaP9IANPC?=
 =?us-ascii?Q?rEcr9JT1lKAR7SRxvM5YKhxQV7aF0PWG+8UO4ZHc6fUgqht3sUSPU2gPo2Am?=
 =?us-ascii?Q?gOWg54LyNfBteUmGRMlDRIdbsjvNXGhhDePOxICUF/8mbktw9Ka0gn7/muA8?=
 =?us-ascii?Q?nmI9wrv1vIKQb3les3EGM1Lc69XXaA/q/W2/fIElKlLw6rcLB9es3192dHZH?=
 =?us-ascii?Q?kpClQKU+Zdr0o+aizmt3FrtdPrCvJ0GUrBq/9XgmL/L+sYWVrQzjXtNOGDkt?=
 =?us-ascii?Q?pbXiDTvBFVbtgN41tXMN+NnoJ6pzm2A0Gfc8P2GVvHqU7hIP7VOhTbT8x9Oz?=
 =?us-ascii?Q?wlPqmI8p0WQ8V0jTuEorTCm9YOC3h8hc6KZ+qPXf5BqWFXtJe/RPIfRl+I6V?=
 =?us-ascii?Q?rGGHS+hAQiHoy0ObmCLf7yTpVya08IIqY+KAD4tePppymv/RgRMmx8O9wChR?=
 =?us-ascii?Q?bbo/eKK7zoDbfwWqfMf1jXIFxfB69BtSraq8CX84u8ENuQAuiZdQJCFnL8Ks?=
 =?us-ascii?Q?mH8uB1LbB0Y9/u0/ppwqVYdBLks0TG1ZvDL9olmxBIn+vDm3MV+UgXxH1h7G?=
 =?us-ascii?Q?Vh+mn2tajwBhcPnBUuyxyj37wQJS0khNt8ELO+gYmMeg6vxT6jRzrdHTGdDR?=
 =?us-ascii?Q?zcMo7/Dl7mbxaFFNVJk9zSLzNramkJ5vQqNZwVP6xAR+sFxgwXvhDHSgLQMB?=
 =?us-ascii?Q?TIyMgMXNz1sZbQjNAqmxyEodApVO6zYWjJkIiIp6o35qu2Mwl50HYdvUxUPx?=
 =?us-ascii?Q?bOxGsFFPL3odvKu/KCAvRrpXt0JCkTg10a1p6DQDIws+oTThm0CvG87Rb2xc?=
 =?us-ascii?Q?wB41Jsur/cL1HYuZOI7B8P2lLVBF7qOTwW0hSIgg1wqM2ItNnQOsd/5udgx1?=
 =?us-ascii?Q?b4GmMSHB68cxHcrmIsnIFqJ/J9P9As+M93uqC9PM43N8hPhmpQxsizFRxrAK?=
 =?us-ascii?Q?cmHfXDdMNDEAb86P4+TotJIXz3jgDcno6ZHQYtxrV51bsSi4z3H+VAJtHDGh?=
 =?us-ascii?Q?cdPNvc1tdnfZZCEV2uSYfQknb0tyFZq7/oAMs3+MrOTDi0JWfLVAos+SufSY?=
 =?us-ascii?Q?z3LSdCKgRBDZdUl5Q7crKNCeVHGxIpWGaD1um3kYJHnG7ev6ljZ1kKRB9pGT?=
 =?us-ascii?Q?zuslCs7NlTYwKyq/JeFYD5Mbu6A=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d672be9-cc31-41d7-449e-08df5aed7616
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:53:24.6307
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNYP110MB3075

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config file supports includes, allowing a single config to
span multiple files. When reporting configuration errors, we now include
the filename in addition to the line number of the problem.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 002240c0..d9da04ba 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -811,12 +811,14 @@ static int process_trans(char *buffer, process_trans_state *state)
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
 
@@ -844,9 +846,8 @@ static int process_trans(char *buffer, process_trans_state *state)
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
 
@@ -888,15 +889,15 @@ static int process_trans(char *buffer, process_trans_state *state)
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
 			syslog(LOG_ERR,
-			       "unable to add base_classification on line %d",
-			       state->lineno);
+			       "%s:%d unable to add base_classification",
+			       state->filename, state->lineno);
 			return -1;
 		}
 	} else {
@@ -904,8 +905,8 @@ static int process_trans(char *buffer, process_trans_state *state)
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

