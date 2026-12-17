Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540496;
	b=m1ZdjrTrpDB9+A9W02odk4NsAQDiujJNQVCaLBsKaM6O47CyeXPBvK+J/oaw7K0RIshQ
	 UghWYhsOlKIT2lHBLbprqVhrrhTBW+ddlsUnTzURn0p+DcH2dL4Rflv4W/QwpJVJCi5JM
	 9roVfF5tWweTGiQOy56oc7vf0z7lHPngrY1UKpYWDWbRtGzGFMye+p3hIqyBmWZDfkD8v
	 VAPM4IlcnTMSkYIkiBVI5Q7tv5mTJQ4wAwuKQ7X296qg6VWrVxBaHaekAV24XMBnOd1g6
	 7s9IQsJnh+Nk0qvmdVMUAQgWMrVUX/oUQhT5GPrjxdk2ymZSI5h/MLsqkJwJaGeTfAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540496;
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
	bh=PYjszCgN36/0ggguWEXPp+JcdfKCYjWttCB7BJBYIj8=;
	b=MCsP/F8iBgT86AKshoxsS9YcCOmTozIl1XfarppblOGjkMqNsemCbL3gUSbGq9peC+u2
	 Js2xK6ENfPldkX1sE9cPIIU1LnXnY5g6jzAqjR368/Pmh5ra1kUBw3i5CXQvYlWJQvtA6
	 8KTsHu5momGdO2Is83hphKUVOgRpOQPZHVoR9qNpQQwuLJLHPAHxNwedL//I5JyyMazo6
	 Z9wZdpHkmU+1vkZmwRcjAGU9kYEYMiUssYJgdB2gCEgQWyJvxZLlTjHIQ6AREGb8lLDeM
	 g0KA0PKBZg24cd6hYLyf3lhMm6M5cbGVQmQ26QFEZ3yh3RLNfLt3KBbA8HA+447/4fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Y6cBgE5T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.44
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0044.outbound.protection.office365.us [23.103.208.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0673E606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0673E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Y6cBgE5T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=N4XJHeZ3KZn6qqhqfccU9aEf/uz2ZwMNeSkm6yOLngfdOMXLJhY8YnAjzD6fJZo9M67KJQNKpvKq/5UzxQEZ0NecoJ4YdoGAi6y6xaXECy7TnQcT56hCVlvq1hbV9cw0gWgIXHRRvUkd3M0MSKG1E4cmG5fs4XfSIfbYJrwptVTP1o5UL57v5jqPYvQStQPJlXrjAMSV7f7w9eIs+9WaMEP7xMBLPBQYE7H2ZAfZXS/Paw1wWzPdBkUIT00rw/ic6yHtHeZN1gibDaq2veYbtx1DfB/Wt/HWgGi0JfZS85PHkdwvaammZrpkV0nhXSZbv0QHhUR54tlMVR//qfJEgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PYjszCgN36/0ggguWEXPp+JcdfKCYjWttCB7BJBYIj8=;
 b=ZKxShq9OJMlNUiToCM253ZMryTAb6pisEq5uqdzwk0HTPm8w2Md2tyT+9wuhQAWCYd+z79K+NPXDEMMFoCUh8ezG77aMZ5mSH6SrIRJli/YU++cPND6TdXD1v1gahdhdVvMKz9IIE/Mhsrqztdc5Y8uRa9oudohmuI1g3FWk0xvgoxnQwQ+Otq46/E3CX7CIlCS2tc74sVSY8rW1VqOa7LfGhDwrjhnOqXEPn3DXRhBWtoOsV6V09NO4CRN/Hp5qTi+GJw4S/PNZ3YSx/kI8lLHcga7hCZIxTPuHIwttZ7uhnmz1p1PETly5Gzoelhe/gNcnD8HgFr2J90lPTS36DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PYjszCgN36/0ggguWEXPp+JcdfKCYjWttCB7BJBYIj8=;
 b=Y6cBgE5Tufn0OC3w9I1TtS+rK0P32up5VdygFt4f/qHQG1aWC71JEwrE6h6eINV2n357zP53Up6nlTEvyGdan/u+vH1xLBEw6rBMG/Pp+URCvfRvtue3lIfhiqF6M6se0e2VGku2254awpTgkZkCct5i1nh0BLGycbV3qwKxbPdqeKbVdM9FMnx9d0lWC3g1YmNQenxb4pZiR+QQxvI2LbhZa5dLIIsgtx8YxxoC5RmMDRbSyOZbMoqiPcAv+XJEcm3tt9sxW11BIEHcfm5ErbEcRlvv7PopsDtZ6MqB2yUBTfkdaNF3koiqEOzrzzUXeA0l1L2YURsNNh5D0rJq+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BN0P110MB1658.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:185::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 20:47:58 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 20:47:58 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 3/5] mcstrans: Report filename during config parse errors
Date: Thu, 17 Dec 2026 15:47:51 -0500
Message-ID: <20261217204753.1413-3-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1P110CA0051.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1bd::24) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 93040115-06c2-48c6-7e05-08df5c7f085e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|1800799024|23010399003|366016|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|22082099003|18002099003|55112099003|261022075727099003|56012099006|261009223027099003|3023799007|10067099003|38350700014|6133799003;
X-Microsoft-Antispam-Message-Info:
	FZN305iG2SxajRMRtSsuW21AvLJRX+m5TP5MZgdjMw4W+LbiE7aJi821HnKm6dnoj6+TZ2pEEE+9+sy6oC7qK7GrX2gT5RfbYE0HV1ikLiJEAWQrT5EyTk70F2lyNV/oK+1mC9/LfJNtLmWsdusrfRpvLQeWaE/eGpPn2rhlaEaQDwCGEVlQlYX+zi7arQ6rfqf5/Y1s+hSqPnrCv2UoNT2u5VL+Tf2FgPjOkLRISfv2Ai+4jdpEWqos98GOADvFLItU3/O48J8VNuwm1btUfa8FyiLcT8++W4LS3ebge88LE4JcHFUTAb93PIffx3hfCus05zJzlh2aQzEwXLdGVkGPSWv7BJB6CiPIJbPVtHiz6+kK/Isp8OnoA9tnKRjOlu8OnPmLdBbiU1UbdZyxDoRCIcwmpdYFojjxTQgR51hhrXGsZkfACIN16Pw43qrFMK0+RMP9YSHpbzPx+/4UCw0nKqNH53AJR7CxYcpcIaHiVZuSdksvaOteZruKxn8gE66lp4IvyeHi3C3iwh7qQ2E2gz81qkXd5t+GPFlwB2kKrajvZavRBitry5popOS9I3PHfENWOl04OcPzGcd/YKtD4ee06RPdwo1Vuh/wyNYQ6oHmM/WCT1PEPoK0OYxyDdYpPsgBHymiIixcWi99hDGAlpRXSUNxiRldqCs1HkI/roDFHb755R7sV6PMzEaxQYd6r2KQSXI2s9ntyQAmXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(1800799024)(23010399003)(366016)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(55112099003)(261022075727099003)(56012099006)(261009223027099003)(3023799007)(10067099003)(38350700014)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0GBMx2WvbP/k0GHUV05IOgC27yJS82/vTA8OpbYavnXodoTihhEN2nZyHy4K?=
 =?us-ascii?Q?bM2L1QHDaprZ8fLB3YbUtzeKMqd5NcdZUSJ+cGEw/3HDIXrsTN0i/MsCaKQ3?=
 =?us-ascii?Q?sFcruHPHOWZJtFq8924rEzNZ/RsROl7eBphgpLB6TNUIO/PQxdDqACZ2Nuh7?=
 =?us-ascii?Q?aHFUi4bOkWR9VO9O7JidPrBt684yJEfIfq+M/AGF4oSTyyuzggt1FMW1ympQ?=
 =?us-ascii?Q?lfjVdzjIzhFPykxIDmGqwYAQVGe9Gz+Wt0voHI6cFWK9LS+oQo3kVEsBEx+2?=
 =?us-ascii?Q?cROAo8WBPh2GwLffsnnAtk83yEC4nHeCxusovEAAA6fmUZrmuAxNhYjpDdwC?=
 =?us-ascii?Q?SiOzQn10I0ge+W18aQ7ROdLorgH/pyC5ltmeBxX/HyE5LhorVbDQ3EsIecm/?=
 =?us-ascii?Q?f6TfENTRgOk+iYYpMYFDKUGMLGD8rMfhX9041w/b+yGHh62iARZwkKlaxBiM?=
 =?us-ascii?Q?zrzj1mnueiA3IK5zzzSv7p0/k0oeI/1iOMgoPk+DiiI6WmfisLOAtCLkzz5v?=
 =?us-ascii?Q?GSTvTuOTMrGEm7SfI+y6iuEdDwUmS3pIQicwcvyVDID2z3WrAUjPxX4sA50X?=
 =?us-ascii?Q?YEnxeCslGZ9kM9NC4t3IspYItQSrJf2CNWH6VGy2FAAqBFcgOwzJwz1jw5P3?=
 =?us-ascii?Q?LSMG4BbrBgngfMWrTgMxGW9YOo6qImOsqvzUvg/Qea6YgiWWSY8EQKTtbctQ?=
 =?us-ascii?Q?30B1xnL8tXdpDfFli3kbzVoFQ/CuhREU2qaGHLcyz7AJP95WVj1VaDJph1Vw?=
 =?us-ascii?Q?Zl8oMNRA8weMncI58h4zJuF/s09+1hp06hPqmN/Csms+nYvbtHNzi2UAUmdb?=
 =?us-ascii?Q?jNuduRSnOEo2FB2HGNZ2U/mVBxelPErDJFC/URjDayRqFR8Hq3zb7OYhom8n?=
 =?us-ascii?Q?ceOiesSsQ6JJpZW/BdUiych8iA4QudqkLpY49JAYL/NP1gp8wqE+IRk1jadu?=
 =?us-ascii?Q?S66610cYrNHu6vXVbwZK9WdMlNc/qs//W7ndN3KfBPoFmUoK1QQjWUcD/D5R?=
 =?us-ascii?Q?2qCF0dVEBvgFs6DZwdqJJVfgpT0V8xriPH7JS+A8DeL38KduWQnMJuTCTvLb?=
 =?us-ascii?Q?0RarwEIr8tIXno/WbQeJOETvPFAZ/LRKGPsJnG6H/AfqgggeErFGYYaCXBl5?=
 =?us-ascii?Q?yExgY3LnFqRGE5wav9D3ITaBpT5KKn/avaBPpn677t1Os7xGd4rTgKK8aUpd?=
 =?us-ascii?Q?yLxwDSvHnB00TzyGWaT7Os4mVZ/R0fpZGoGyraYGQ4TLmQpiANssg2isq+nZ?=
 =?us-ascii?Q?IXbvdJuPNwKOtmrPILtE58FZ7QfF9kSpJI++yhXINkARSlDVyLCG+zoRl68H?=
 =?us-ascii?Q?f6L1SGAXKNKIPyz2wG1OtqZURxzsLgYIuUGAHaJy5sgUcw1J3z94d16IE+cU?=
 =?us-ascii?Q?Ve7LTmiAM2MwO/fMYisLo0Dgz5tDfoIGeehghX4eMxbhggJt3IPcY7w40DZe?=
 =?us-ascii?Q?zu7JPHSjVxHU+NEzY10800MrNLazyIAHIn6m8zkzoq/b3uQ5J3Isv12t0rav?=
 =?us-ascii?Q?fMuISHeoeOg3L+0YgFl6iT8zhjPveHac/GG9kYxLrSmljM5NjCGFNbD9KFqd?=
 =?us-ascii?Q?J6S8hW8FyyYcPi8fiapetA6jSfIap5x+16VgHDtlkrcJEs2U0GMKgjSr2wuS?=
 =?us-ascii?Q?eOsL7rRQAVaX2Fg6M0Ux5hugSPmE4dC0/aKNLd8zuRwBv+EMSUrY+rMkFjCG?=
 =?us-ascii?Q?4S1DAq+pWnEX0/E84DmZrQX5ypc=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93040115-06c2-48c6-7e05-08df5c7f085e
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:58.1790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB1658

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config file supports includes, allowing a single config to
span multiple files. When reporting configuration errors, we now include
the filename in addition to the line number of the problem.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 8506758a..a4fcff70 100644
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

