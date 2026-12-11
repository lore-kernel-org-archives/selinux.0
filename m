Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024466;
	b=ww9NR+u35wp9GHd9w8R6WGFE7IVQVOZ7Lw/6Z7dL5F6pbIMUeyPckHWbyhzaIcgvvTmc
	 4cQo4mTfiqCJomZrRemvBTl1x+/bLtFhlYPpHxngxhjetfCsuC18P+/pt5eFMkRulY5GA
	 ey+Jvo6A8O3QLQpilONmXG5FzMRNN3x+Mijx5Dv1UTEkFKrdAm1dwWLgAoN3OSO5JcmpY
	 hLjKZhRpJp4IwdhqzR4hVeNFKOYJvQzaLrsX+hfulA1z4ZFZYFDWBXI6G3OTpf6NRpoHQ
	 tiwaHidA/kX98TYifuD7pb/MoI11zAhryXWK+kBDRYMkQcXmSGKDXC4nv5qCW6evK5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024466;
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
	bh=5BMPbRm8XLrdbjqKanPeuDPYQ1m9lziHHN7I28DGTac=;
	b=XHOkxXXBgcCyCif54OUbStD1TPeFeVewbIsz+5p1L/IrGW43vwEzLcCwHfV2Q6N2ZGSC
	 xJqEKT79g9hiC4nleDm3Yrmk++5FJoxXzfRsdX9ygXpKvWVh5Q1/j7NJ0o/vIJMvcRUiS
	 /FOuDYcihNVjtypk/B/u/JqFqQm2LRUP1RlWjnUdi1zA2B/m8wrwpOcIucCVZLmaI0QNS
	 xDrN9HlzGqF+XOcI1ZZHQn0ZzIJwHh21MYOaNXPTro9NkquVhlB2pZMICTi1QZQXCb0Og
	 uQh12MNw08fFzzb1FnfUz5xtHHc7gfEe0ecD+vyOvo8kUB6mfUv1M43P0ySddWXugXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b="KR9G/NHf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.62
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0062.outbound.protection.office365.us [23.103.209.62])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49E1606A325
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=KR9G/NHf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=VgHFMZjuxzJxkaQQXMvm1am/2t5KkzvcL0KL26vSAm5jJ2aYG6Fm4pTPw9lDKtWWhW+5OqoxbdXoJDC61Htq24pKJC9qw+Kw3M6wZ+j/sY9H37gFZ6Kh6fPCHr1fSmnBEVwZqAA5bj6/GJ/lH7m9ccodCQgfeQiafULQNSrCjfdtpwY0+BLaLIigGQAzI2eSD50ZGRAtVFoOcbvggtqjWATSHG0Uv+Ez8pswxXPy488JVOwZvwCuZhi1IFh58O+caMgTK+bZlo4Hv+qG1ZevOdAryR41uBimrFpGsk2St6iA/SLUFyIZcK4N/DRR4MDLlCLLmLQ+0bcjb98B98c0QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5BMPbRm8XLrdbjqKanPeuDPYQ1m9lziHHN7I28DGTac=;
 b=DJ6ddJyR3SFkfF/Jj4VsOpwkhZUW1jDWPly9iWsUVw9VBF64A7Xh6snYQNas+pGSpYMHt7KRdJD0SKBK3MRlLxmyaov0q+mamfgwYKFETQVKVWZiSllUMQW63jszaQ/oy1+ZGBL4GpyscXQCTslOWecnG/6UHcDgKlZsId2slAIS75xhoh2gfwJ6Bp3f9hBuZawdcGP1Hq+0JUZH636JFohV/FOS7YrNK9gKdGvjX63FDUZkXOChgeAJpOGIY1ruMz9eS1y7t5WrNK2bituNdvTWfeJWn9poLfWenQZr82EvKW3++hYfkxLAWiF8ugWmsedZUgRqKMGCi0x/ZwH43g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5BMPbRm8XLrdbjqKanPeuDPYQ1m9lziHHN7I28DGTac=;
 b=KR9G/NHflWTZkmNGgO78goqcjV425S24S8Qh13t4C8C3noLMRH5R4y83A8bN4jolZbEmS+wiS6idJLjBhu0lUPrjpV5RAKk6J0h6vh5pdxT5wewoks8Gs0ElMqv2gu+x1vetPJvLVBsBtsx+7y+tcirWE7UeLybjsomYbVSpBrA5xEbFKOmJQi7cOFUr2eFgvoQGU4gNIq2FluMjb6U6RuvzaunXiWJaic+UR4/zq6u/y6f9chRz5OqlBhTfPH4buTXuz8wlvNzo19VONtm/Gir3XGYPrI97e6oXasEppkjmNOTZ3EqofQPbqDDpGOW/hKlovrhKpXrLdheEYNmHUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by PH3P110MB2101.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b0::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 21:27:34 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Fri, 11 Dec 2026
 21:27:34 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 1/5] mcstrans: Fix reloading of setrans.conf
Date: Fri, 11 Dec 2026 16:27:09 -0500
Message-ID: <20261211212714.1174-2-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0052.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1b8::8) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 9acc28b1-a892-44eb-31a3-08df57cd922e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|22082099003|38350700014|261021123027099003|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|5023799004|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	9LsBiGWtkUaYi3oJHp7NeiGp4qcMEZyo/NmmLtHAPjlceBZS1M+d09TFMwKx3Ww+WpSJpVxepj3ScA09MDfZxSp1/DMUHXoipMZoHQcv4oZbuc3vGsaDyx68yRKIrnJVFn2TlkjVfoAtVafEbc3f7Y3NIp1ia+/iV0h1Y4eOG/YMIGtJwmrTEGoZKdwKXcFLMrFNdWaa8UTnXT+Op7jBmENcvGDRjNwju8CAQS7whRa1v+AkF1mTeX9YWkG8Ecxae8am8Te+ZInSJSo70+M44Wo33J55JBPnDtPLt9F2tubCYuCnk7n0sEp4WKk8jEpgBRGrK9NJsUvmQ0z/0cdyL+a0MZ07+e8jpRQzSkh8m1BTr1TAnG7p/2r7ogvMwG2yleRDVLJCO0UdTsTpvYN/SNRNsWYJ/G6BQOrxPJQ5d/D7XiDsyLbyMi8+ldC1qorh+uECgb3ILLnitOeqEQsWrMqTvtEHrFcHhxPHHaTC+ptdW14/2939qJ3tiE9BWjAukVdJKnCahKkQlRZfutjF2b+svEYU6yjBwk5C4DB+ri+OsWKbe+2Rjn35ok4/VXRCxKI5rj/GuPQRPh2MGXeLgiVZKeAcBIMd9xtV0g6EMB9dPoFGn+9zEy3G2qDSGMucxQ+tM+kpOcFluO5HGdAK67KGQQiatDPGX+3zLC6/lzuCPQMmOd82LMiGdP6cmDJeqyeQnwjnxUUQVRMTbNJOqTJescA0NhdAcF2Du5qMxIY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(22082099003)(38350700014)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(5023799004)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1rKiRNtuWSO8TPN+sHZauJWtN2wyanFBbfP+hwm4KFvUIb5pKDSl6+ueF3yF?=
 =?us-ascii?Q?4HDWqNlqCBZ37htk2NsH588SGCMy0SdkaBqVMVaSTFRohKGhUaoyz0Gdba3C?=
 =?us-ascii?Q?ewhO1RbxWMdX/axztbKt1hwHrRr3Y3QFHjMv8+JvAA4bJXjKDs/UDRc3THs0?=
 =?us-ascii?Q?xH6xoQSjLPm2T8kumfQCa9qnIcZwhHiOLpfMt0b0ewiC5uhtw8pThF/tDWLL?=
 =?us-ascii?Q?yt/wkWyYt7zt8OgK/r8Dz4ecDnXuZvCntcJDHC93o+2QyVpxtCsodYFKfktx?=
 =?us-ascii?Q?ePiK3pgewAHlvBWs6sCdQoJHKd9P2ZIYz+/FVT69KtlHfutSqVAxaTr9oSwh?=
 =?us-ascii?Q?EzcYL6T/dDZvnJyG//ha4DHi9uX3LriE2uKT537auFxgZFekcUBUnaLusBFd?=
 =?us-ascii?Q?5miFZUkRxgeyrkf0dRnUGD4wY2ARxIJC1f//pR00L7Zhaleqonco/wngd242?=
 =?us-ascii?Q?wyrJ971IHSpIZ89J/7AkQJcwXCTeCTsGWCFNa/lRyAE8l/tfoUVQCuwbY9BR?=
 =?us-ascii?Q?po4zpSjai2F2UPWucS4tToeIcomdQukR2EaYYa3Z3V0vrxqRDkBBEaRIfsk4?=
 =?us-ascii?Q?Dw/vj3W4afP8LtL3aC+HXJmmohrVMM9MyrSr3iYkhVYSIruUXl9wLqUwNfO5?=
 =?us-ascii?Q?FjJXiu7x9bA5IrATVw+MtjO640nvAbbjiGgrF7cHtTY+IqtWLqaVg635T4cV?=
 =?us-ascii?Q?LviF8SCgbDhriQbNugQtOKkeeFa2xTCvH+y6QxbR+41sQf/b3aR/6EbG97i7?=
 =?us-ascii?Q?Z7U7wiRmwcd3PUBn+7KwqNrqgqhb02XY9ue7JXWfzmE0soJyTRUrFsPWFU0p?=
 =?us-ascii?Q?Ebsfwxc09B4209hsTXY2ovSspqHaKI0afRlm0X1I3IVzxIldzCxJ6wr1UVn8?=
 =?us-ascii?Q?5UsqLG5vH9N1tskLMoW88UNiGF0kjsvXXPkeIt5NzjPZEhTVIK4cVvHASrwZ?=
 =?us-ascii?Q?FMbLulnYNOa41/NzOWRrHQcGf4OYVkE14Y7eT/gMj+Z3D2EYHvPpeV+nPoJy?=
 =?us-ascii?Q?DqtniDlwmsb46J56y69ayq1bmUD8ndZ1XDu/KjAottCRiM7cQ0qAzu5aZnj6?=
 =?us-ascii?Q?JwVwKIDyvsskJxrbb8ZAF+UkMGuj+otoizwW9NrHBYJT/BR76nxjA39btwBd?=
 =?us-ascii?Q?HWINTHOFnYIg49PFx8EtMeBzDLUMtXtQ0Y2SAsApYrt6NktU1h6E0n7Yo6EN?=
 =?us-ascii?Q?bOYNdZ/f0ORmZgGGhWYmp5yvvF4PWLH8okMYxBQddnvlFGvxoTVFQF4nduXG?=
 =?us-ascii?Q?mYpCnD2LnhizfFI+sYwuRg+RiS41dqeR4EA8FcR6/j4mZvZi++sKF4/5TiPv?=
 =?us-ascii?Q?0hCqlHXmn0rFNN7X3HFB/hH/SlC1szEq2hEN+P0MaQ8OgwgQ1k9KLHxnOLgx?=
 =?us-ascii?Q?47nzh6pB5xMUA8vMvuw9uRvWWFoVTo8uLcz8tO2WunUeyXCZsjG18os8u/Kc?=
 =?us-ascii?Q?6EitQ2a0MJtf4PmQzzeJs6JLK6AB772GPNtQmFQO8kURMU6SK7lQX0vuORAB?=
 =?us-ascii?Q?GkGwvWMHt+XkYftCxywdlGMciigoK+QgXa3s0A88TdBHNIdNr8OcMbnghQHZ?=
 =?us-ascii?Q?ADhaHZtCnPgN2XmDJuTdYr7k57eSQpkWBcMSrObHe5rp5i4AhhFpcpgHMq4g?=
 =?us-ascii?Q?LF2UdvVOGAQIX8P4nFRKySMQF39e9uzlVowueak1mIz9+aNPzqisWJmE8ZRo?=
 =?us-ascii?Q?DwZ13j0MtyTkwP6yZ0PacQQzEQE=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9acc28b1-a892-44eb-31a3-08df57cd922e
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:34.3766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Parsing the setrans.conf configuration was, and continues to be, a
stateful process. Previusly, this state was managed through the use of
static variables in process_trans. This works fine on initialization,
but when a new configuration is loaded (in response to a SIGHUP signal)
this state would persist when loading the new config, causing the new
config to not load correctly.

This commit moves the parser state from static variables to an explicit
state parameter that is passed as an arguement to process_trans. This
allows us to explicitly reinitialize the state whenever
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
 mcstrans/src/mcstrans.c | 148 ++++++++++++++++++++++++++--------------
 1 file changed, 95 insertions(+), 53 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 723aadca..c8ca4e91 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -149,6 +149,40 @@ static unsigned int hash(const char *str)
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
+
+	/*
+	 * Configurations are not allowed to have a single category be set by some modifier
+	 * words and unset by others. To enforce this, we keep track of how categories are
+	 * being used as we parse the config.
+	 */
+	ebitmap_t normal_cats;
+	ebitmap_t inverse_cats;
+} process_trans_state;
+
+static void process_trans_state_init(process_trans_state *state)
+{
+	*state = (const process_trans_state){ 0 };
+	ebitmap_init(&state->normal_cats);
+	ebitmap_init(&state->inverse_cats);
+}
+
+static void process_trans_state_destroy(process_trans_state *state)
+{
+	ebitmap_destroy(&state->normal_cats);
+	ebitmap_destroy(&state->inverse_cats);
+	*state = (const process_trans_state){ 0 };
+}
+
 static context_map_node_t *new_cache_node(const char *key, const char *value)
 {
 	context_map_node_t *node = calloc(1, sizeof(*node));
@@ -752,23 +786,18 @@ err:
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
@@ -789,7 +818,7 @@ static int process_trans(char *buffer)
 
 	char *delim = strpbrk(buffer, "=!>");
 	if (!delim) {
-		syslog(LOG_ERR, "invalid line (no !, = or >) %d", lineno);
+		syslog(LOG_ERR, "invalid line (no !, = or >) %d", state->lineno);
 		return -1;
 	}
 
@@ -803,12 +832,12 @@ static int process_trans(char *buffer)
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
 
@@ -818,26 +847,27 @@ static int process_trans(char *buffer)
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
 
@@ -850,73 +880,78 @@ static int process_trans(char *buffer)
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
+			syslog(LOG_ERR, "unable to parse Default %d", state->lineno);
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
 	int rval = 0;
 
-	if (depth >= 32) {
+	if (state->depth >= 32) {
 		syslog(LOG_ERR, "%s: Include nesting too deep", filename);
 		return -1;
 	}
 
+	int orig_lineno = state->lineno;
+	const char *orig_filename = state->filename;
+
+	state->lineno = 0;
+	state->filename = filename;
+
 	int fd = selinux_policy_open(filename, O_RDONLY);
 	if (fd < 0) {
 		syslog(LOG_ERR, "%s file open failed", filename);
@@ -930,10 +965,10 @@ int read_translations(const char *filename)
 		return -1;
 	}
 
-	depth++;
+	state->depth++;
 	__fsetlocking(cfg, FSETLOCKING_BYCALLER);
 	while (getline(&buffer, &size, cfg) > 0) {
-		if (process_trans(buffer) < 0) {
+		if (process_trans(buffer, state) < 0) {
 			syslog(LOG_ERR, "%s file read failed", filename);
 			rval = -1;
 			break;
@@ -941,7 +976,11 @@ int read_translations(const char *filename)
 	}
 	free(buffer);
 	fclose(cfg);
-	depth--;
+	state->depth--;
+
+	state->lineno = orig_lineno;
+	state->filename = orig_filename;
+
 	return rval;
 }
 
@@ -950,7 +989,15 @@ int init_translations(void)
 	if (is_selinux_mls_enabled() <= 0)
 		return -1;
 
-	return (read_translations(selinux_translations_path()));
+	process_trans_state state;
+	process_trans_state_init(&state);
+
+	if (read_translations(selinux_translations_path(), &state))
+		return -1;
+
+	process_trans_state_destroy(&state);
+
+	return 0;
 }
 
 static char *extract_range(const char *incon)
@@ -2212,11 +2259,6 @@ int untrans_context(const char *incon, char **rcon)
 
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
-- 
2.56.1.windows.2

