Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614408;
	b=MMN+0bbXOyDzklHND4yOGC3+xeASofcx6wfN+3oJFLnrCY/nK1RPD84F4uGxDiwz4UCc
	 dkPi303X7VGloDRnf09eNMsCKF+R9IvHdNOkyH05TBrBl0Dn24k0Yh5+vcMcmss/1jN4m
	 hqpItdkBzqcfDdDkZZhJ1OkUqZWqBAjFBsvWTADBaOEonjy1QUb+rrdwtP6MffgjaxKOK
	 Yu1kaiUMAOiPk2XagLUbjACqT4I4XKMKRjIIYl6zw69ImqUBQRndZE0hMLfGXifhBYVd2
	 +qjE9Y1dAR7FIy91zx0bXGdKakgSCgEcqT4AJZTvcxfg/Tpai/JlAGormel4r6jO4Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614408;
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
	bh=c9phCR8jMVUDZsj9diOK7Z5GeSoNh5x/Se01riwiico=;
	b=nyKa+/h5vcfNWqOA20pHyFHeC0XSwbnrE0/yL9AZiyO6RivTdKHdrCYMi3ZX1ONt7crf
	 DYCjaFwRdw4X3q0FKudlpxxdXqrcVh3Injs+1iwSIqBeFbHwnReqLAMUypV5cM9jtaM8J
	 iIA1yEai+k/d8u25a1qw4LJqpPszjjLoSpoNuMEXE/uxFVZr+7IwrnFjdbYGQg8M3UP8b
	 0djinDTUepQQFfYbbgtgZNJ+Th+Xj7wOjyAU4PWYbhhhyx3oNrTZ2SBAhsFXKLN3M7zOE
	 Vx+X0JZUkTIVHN3BH6az9QyIWtHHHeiKTw5WzXl3gvnt4JVPOqzc0MexgVsyGTukfsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Pt2gAbgZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.50
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0050.outbound.protection.office365.us [23.103.208.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0075606A32D
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0075606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=Pt2gAbgZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=ufiHmTaf7hb9HeP2KjqdLlA9EAvil3uW+XX86t4M9pphToV0YIGf1165N/drD+XGnzhZDBrCNBc+YCZsIsLxk5KvXmDDIsGcn5h+LSoagrMjv+xKBy68K8gpVyfqowyTkW/L48n7a9eSi1yZoMYRVUr/8DEc7J3Joe2YTXn1abeGOJC0Evpk7lm4SrPAqHvhOpa6BLnHLgnda0dONkq5LcGeqkNpSjp9krrkDHqdlg9e8JvKV6Xcr4LAi0OGkPUfK4lK3bhAbzvmG71GIT+HWhluNqv8kJdYN1JrkSpaACJZPRHw7S4bYLXPWYxV3pxmKM/s4EzXPwQp4WeN0lE1eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9phCR8jMVUDZsj9diOK7Z5GeSoNh5x/Se01riwiico=;
 b=MgqZidNhbLUa9SUiPMypDWn+Uj9HbIyqkAiMy1k8qyeIIyD53FCjoeQkyk5mqQC9gc+J/PDvBgauc0011pYWkNosX1888kzPpXjCJUJVLgODRaAjrZmDdyrcFGx2fUoDWoIJkNy6N9yCOFjO3hp+JanrIXAY/FcvMTLI/lHSBK0jp/uOJ/oQNVlzm4GIUmp3M61VC5Od8wBcH0vShgEy9Ji+PYehYgQN8vvaLI/1iaqQctxEM5Fx9zmBFSYZkYDJLysnqf/ckO6KA1kRXGSJHmBDwI2AaDeHzRoS64Irid+zT+nAMm4Y13mzhzqR6qXj++QyVVNefrHLs8YMSyalZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c9phCR8jMVUDZsj9diOK7Z5GeSoNh5x/Se01riwiico=;
 b=Pt2gAbgZovmnptBRNRCUMbMtHGZJsI4JinokojEZY73u5R5ZZU9tsyFs1c3knMnmEBe/u/E6uTXGpvX22hp7QQtkfljPhvgX9cjZmYbsN+8g38qJgVOYXlDYu6gtu/XX1+7J1M1ISzXktOEGiQqIj5wjKUhDmIhcv/+rfjOajCdVPjhUCgPb0/QCvxH3MZ4TTtlyYnt0iC60nkpwioX1NbxxUb2WbINvESvQo1HmHkt5NVBVFWtZeajckzpbHWVcWqOJsGsmkaOAMZE+QbnVUHesEpby8bOHzQcogehDu4cQN/QC/Eg3gwKMomPQuZMoGFOb5a4skRLa1TJY+5sTPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BNAP110MB2079.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1a1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Fri, 18 Dec
 2026 17:19:59 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:19:59 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v4 userspace 1/5] mcstrans: Update parsing of setrans.conf to use stack allocated state
Date: Fri, 18 Dec 2026 12:19:40 -0500
Message-ID: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0043.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1bb::8) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|BNAP110MB2079:EE_
X-MS-Office365-Filtering-Correlation-Id: 78deb643-5c82-4ff7-096e-08df5d2b24fc
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|56012099006|6133799003|261009223027099003|3023799007|38350700014|55112099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kLSdi23KrKuVOcEcjCUsMSIvHa1CYMXOI1Z/XRrqL32TqLb53b8dKebpvzEMls3IIliIETzDCgSlH83vxtnaJHov3G9yO19jWa0Hi3yU9oQmJBvQvKV2SEzUIQSr5pGNseBsL0w2YspuIk8M612xggiHwYk7eIibr/qN/GJF3cbXkn2++RCW0a+Ev1cBwin+55GAsdMIAMWc3jGEjtCY8QtmC1vFf3D/ljLXnpTLzM2PxwW/dpO8dgtaeB+PYeWQkv1WaSttiRMQen81cFs00FmfYx/03xjYX4KfeY4bPUs0O6kIJJ9N8j66mYhed5DnIdInpaGtAxUzLT3ZkoS8nVGEMeLyu50J2KAOM7cGpCYHIeGkPN4xvwNvwl/i8F5wSl2feamlCaeNvfwCqTfSRKPhKbdlhyYlJXEG8yqFCXxVX/ElsdDuiJw/DncpsGBeE/AZnl1TLd6OJ5zL74fn+3rvhqlzuBBrvw7HpZkJQkwbuQoUGDXzckZ16QHC26HUN/IWO70NVqECWl8zYxuZlbEHITZHyEZ1UJ3tDGUeM6qU6TBrpbDFQ+PEYTPQFtTx/X99J0AIq0D+keMxz96jg/ff7gpZ1lxBSVEK9QgIGGV+p/DK/FlhJ9ieONuw+IlM4dbQCN+FGRdf97hryC/QnL/HxnNtBqqCR2E8+Y48RjKAiDDRq6u1yY7wQ2ByrEKX4Lt67h5mPqAtsz32Kjori3oxrfgXiLLg0hJdWF4QEjo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(56012099006)(6133799003)(261009223027099003)(3023799007)(38350700014)(55112099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WpLIWff8jqKfiayfWSeT7NXr2sbzRNixtSNYg8v4QOLi/0DHpY8LXESRbECx?=
 =?us-ascii?Q?2RV44hw46HlS/kki7w2N4jU0N4708Xocd09lwi2DLPym7XCdjA+JeNqAQpTR?=
 =?us-ascii?Q?YIkXcsFqm7ceZkmQVEXFBKoj6jqTFrF0+tK7GJqAqIPxtcgHikphxIfxCzsh?=
 =?us-ascii?Q?gEfCULRjHrxn3haK4DdyNarzWqJ+Ec77dhXsjuNRBW/zcSkRJliNmg7F2Dh1?=
 =?us-ascii?Q?zqPdCDcCZVoKN4W4uvRjVcpBeLXFFvEUu6qwzfw8NZ/L0hYWoXQrEvOSKgnW?=
 =?us-ascii?Q?txOdNsJZTUcIfD3T45yn3SVXAYcWb2bteyEzrKuE3bdojBATlM1f8NTzT/pt?=
 =?us-ascii?Q?kdalGOBrBBpNsQszlPEQfDhF5fYbfp5GzzkUZhL6fXfBDxSYS+229vFlzNuc?=
 =?us-ascii?Q?hZAf2aZOs0L/cYoM4AlQ8BurbQ74X/oVlhL4LZ5fZwdkcTtNtlxlOwSfn58f?=
 =?us-ascii?Q?J8L1CR7FEBrxNUZ4xuCbmdO7EPYhzc63vjOXa8xpoTw9V3Z6lBL/S/YdqMwj?=
 =?us-ascii?Q?G0ADkFQVlX/llewiTc+z7O9uxMlljsVAyKdGm7RkT9WMcc/dhy9arEK2pjyM?=
 =?us-ascii?Q?Gp3VIN2fXPEIhfNMhHfsMg0ZbG/otX+CM53HUwiZ2b0j+oRkY7ogpBXl64DE?=
 =?us-ascii?Q?OjXJsrwSyjuwDCBCDkoV8xM7aYipQHOkYOmNj+9ezrUIA1VWdSyi7UpkYxgA?=
 =?us-ascii?Q?hnPJTC8O3TdL2AHxvBOgxyljBFZdy8WWRfEwZznGA9ptg98WmGE50DIBXfVM?=
 =?us-ascii?Q?CbLe7+zt3njiyNq0AecFqq6MJyzdj3lIPoah/5t/ARLGObu6Wy9FqCGAasZ+?=
 =?us-ascii?Q?I2jjt8m+KmoOXtA8fB57m2RGwdRGYm24/92Rv42fv3Ojc2jtSQhBHn0tQe/J?=
 =?us-ascii?Q?fMSmoo2e/JZQqdtY01u1zVSiPdEvdDexVEoCvsquUrQL1YUfa2o88nDENbD+?=
 =?us-ascii?Q?yZXKEVOJY93cDOMUYiU30dHfg3X2CeTd91UITu/+7P3DTZ0OMwDRfmJPh4zC?=
 =?us-ascii?Q?YqSrELgskYfc+sZfr+wp2EwnaC1vudqNtY9t5FLu342vMZ98aHFlWCGiqv/2?=
 =?us-ascii?Q?Auo1i+8IM355uifNRuo7Si3zRYc1E9xFbSQjAfyKAn4gBkKBKMCVI4Q9oBos?=
 =?us-ascii?Q?jNg4wyKb0YtdQaR9fgZu60c7mAy/UhPzVuCb474EARGJ2zTdzSm0nSbFs3Yx?=
 =?us-ascii?Q?MUSHm1GcbHj+tvjSeFns2OHAR8HBR1dfeY47JqF1UzX/tj8F1crday218td6?=
 =?us-ascii?Q?WY4doAxvbz9iuPyhq/YItFVyb6Aam4MK88P6JgBb3iXllj5M2aUlaDl7ZT++?=
 =?us-ascii?Q?cdzfxThEmvdsHix+MxnyABpgFpVOg78gsYzfl8DgndHAX8+JG1/TyJmB/OiF?=
 =?us-ascii?Q?F4IPiokLeSrCUoZFYQwntAKhPEeSVMfdQwaUw38nRklu1+ltwmhYamG+Frmy?=
 =?us-ascii?Q?xmrJtEEAgGznPt468VOjfuoTgyehcXOLtrURHVxGPvGD5S+L288se+1v0e9f?=
 =?us-ascii?Q?RrfRpMyxBiy9GsyB2uUJvO2tp3YvzZ2sSRmRLU0av0AAYiaKp46HZsv6FCSn?=
 =?us-ascii?Q?h6n7Z6lUf/IV2CHLL/9QmzRykBBTGTzVGEcz/CJO287ittKsTsWDQzOGuJeg?=
 =?us-ascii?Q?FWol3FtoilZvTTaOgD91heFPo/7iU7o9SmiLNdiONJ8onImaAEsP2uuqp/0p?=
 =?us-ascii?Q?ojX4eRPntAFIDRx6s3qdTUTVebI=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78deb643-5c82-4ff7-096e-08df5d2b24fc
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:19:59.6991
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNAP110MB2079

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Replace the static global variables used to parse setrans.conf with a
stack allocated state variable, removing the need to explicitly reset the
parse state in finish context translation.

We also take this opportunity to address several other issues:

1) Correctly report line numbers for configs that utilize include
   statements.
2) Reset maxbit between config loads. This causes no behavioural
   changes, as a too large maxbit does not cause correctness issues, but
   is good hygiene, and may improve performance if the new config
   requires significantly fewer categories.
3) Add explicit error checking around getline() when reading setrans
   configuration files. We explicitly ignore EISDIR errors, as globbing
   in Include statements means that it would be easy for existing
   configurations to attempt to include them, and we want to preserve
   the prior behaviour of ignoring that situation.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
Changes since v3:
- Test for IO errors after every getline call when reading setrans configuration
- Ignore the EISDIR error when reading setrans configuration
- Typos in commit message
- Mention explicit error checking in commit message

 mcstrans/src/mcstrans.c | 163 +++++++++++++++++++++++++---------------
 1 file changed, 102 insertions(+), 61 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 723aadca..0364f819 100644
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
 
@@ -850,98 +859,129 @@ static int process_trans(char *buffer)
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
 
-	if (depth >= 32) {
+	int orig_lineno = state->lineno;
+	const char *orig_filename = state->filename;
+	unsigned int orig_depth = state->depth;
+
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
-			syslog(LOG_ERR, "%s file read failed", filename);
-			rval = -1;
+		if (ferror(cfg)) {
 			break;
 		}
+		if (process_trans(buffer, state) < 0) {
+			syslog(LOG_ERR, "%s file read failed", filename);
+			goto end;
+		}
+		errno = 0;
 	}
+
+	/* With globbing in Include statements, it is easy to get mcstrans to attempt to read directories as files.
+	 * We allow this to avoid breaking old configurations.
+	 */
+	if (!feof(cfg) && errno != EISDIR) {
+		syslog(LOG_ERR, "%s file read failed: %s", filename,
+		       strerror(errno));
+		goto end;
+	}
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
 
@@ -950,7 +990,12 @@ int init_translations(void)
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
@@ -2212,11 +2257,6 @@ int untrans_context(const char *incon, char **rcon)
 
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
@@ -2232,4 +2272,5 @@ void finish_context_translations(void)
 		destroy_cat_constraint(&cat_constraints, cat_constraints);
 		cat_constraints = next;
 	}
+	maxbit = 0;
 }
-- 
2.56.1.windows.2

