Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614410;
	b=3NXfaTv0FUdw4DIZ3WgUpq3lqCb18sMsiAC2nW1KKF6vAzCFRfy7Sd9dUTpWxek3B6qQ
	 Q0tREQ4l78l0P3rbwsYVGgf0PrfEn9Qo6uJiKjxF+L0ptMHIR3arYMmybAm9Afthujeuf
	 CJacbglfUV5hZxV74TIrueOgLgWOHEaaE+ACkhh984bnG5j7fPzsNMZ9/3IbBp15xNmYq
	 j0UDmkanyHRgWw52UQd1bEbH9GVuIY9+3WTYAAGOUCCbvlcqy2B6TCFaxRU7+IPOvmOoh
	 4Ieh8+ZIAa3meusU2mqS/rI/Fx1tO+ZedO+SgG4wCqwD3xps7MhPsSs+8s4WjrjL4PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614410;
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
	bh=TH5iLDavhvKT0XTCoaLdpFdm1o1SBsbnmG9L570Lmc4=;
	b=zH16ZIKbEH82f/gSwciRj3sVa9F1tR2dKpohmSFCg+A/r9SsiXvLVAiGGrthIL40CvUQ
	 IFbHHdY2GmaXSu3ridhr9HVcslnDaIsLIc6i85OX9DGf3tAq0Zm9UXlgEabCXFJRp3W4D
	 xD9SO4EX/fFnuEx24I4brHl5BtHtlfOZHHMFSzSoiZ1W0xIZ+KYuzOXYcVAEmpqWVyS26
	 YMwbWOhXxwBxe+86g7NpxYKLPNKoniMz5NRUPFQtEtQQOpzd3rc4Ul0ORY2QRL7M8NIcK
	 EnCv5GPnO3VjeLpsit8YFBztZMO8bGJdSE3gGfX4NEGBXqGjUW8PiDEWu9bIhOZMcoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=auoxo6EY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0047.outbound.protection.office365.us [23.103.208.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F59606A32F
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=auoxo6EY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=YAtlIgS5942MPyBCA7JvQuMPG/+07jTsf1aJGlAd3EuHJdw4hAJh10B0up/p0sH36efNBgRdY0ZOgUzYYfCh8aKRSi7f3I6hWuChj2Q06GZwpX6fbZvHOcvZF34CJzU/eB2xOQue+puZ31FG3GucvKagCcGqsGUsI3M/dSFEDGiJ68HQt8+2CFviuPtDKrbqljc6wRx6d0zI5hYHDcO8Kv3DY8Pc57C0u0ZxpDroWRmaHppDHdcu/DSjTF3O1Pg4t02dWII/d9lrf9YOhtK9RfC7dcydRJGv0tYKpFrAq7QMpovL+52DxE7KCooiG+3uEjEaRFa1nLlqAKUIPoCY6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TH5iLDavhvKT0XTCoaLdpFdm1o1SBsbnmG9L570Lmc4=;
 b=Ou3pzUsnyS5r7rtQ7J++4hf6iGq/tnuaSBsdR8mJBqzGC5MUjZeMU8f1BqZ+t2u0yY0Ij6w/Yn4XXPbjxZKsWGjEso3/3SRrwtHSlpgGFronX+bTmW/mMA10CcOnkBHqA+VUAGCwv+QVakJkWfwkasakdpFmLBhAQ7AkDZi5kflaOHjtMT0BazIISObBi/CfU2hpoJK1d3Ir1IB4bkbdoZzj+udlDq7psKUgWRF6hqaNXzsQ0DL+1K6XNf/SCDaqV+njw6IQ4rZlkipSKZVSIIZRw0YvqKfMNO67bYlO+ctHDOn0ZSarEwqh/P908G8vhUn1SG7mw5I8IDTUGVuOzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TH5iLDavhvKT0XTCoaLdpFdm1o1SBsbnmG9L570Lmc4=;
 b=auoxo6EYK/p7ceFv8qi8y/kQtBlB/npPckjD/fis24vQRlvFM/BCzOLvHvbiHruYci8mDYzSLFP7Pc8dNWUUV6tRtA9LnHJEqUSCNIZuQG9+brDhqtKsEEFbq6wsYmhdqmvgJQEWf9HD4XxUCufoYUFIFurH4m6yJgJqjfN9hwMDic5ZU83nkGz9xuysawxmywxrRV3tCFO9nJlk8ZtG+K5QrKDo5wC0ud5raCKzXzkbjK3O1V5Zhvb6ayfHXSF/G895KB4IbOMpJ3F+Ig7yWFNJR0F8O48qVy1VQ6DvjugwG/qOrctkR0Qs3eLypQ9WxnEnJy3PpfSesbW3WcnKfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by PH3P110MB1859.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.19; Fri, 18 Dec
 2026 17:20:01 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:01 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v4 userspace 4/5] mcstrans: Error reporting for glob failures
Date: Fri, 18 Dec 2026 12:19:43 -0500
Message-ID: <20261218171945.1611-4-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1P110CA0093.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1c7::24) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 4752ba4c-ac95-4c9b-a6af-08df5d2b2577
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|38350700014|56012099006|22082099003|18002099003|6133799003|55112099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|10067099003|261028144727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	1A8yv1v4XMPk3Xm3A+b6pMFhTbe63DsYabNbn8jgfuxfOsS2JZEb9NabG4J15KkC6O33/viUON4aFDMH+g09iQbcL0EnJZxbcBjjcjon6ButGPM0bd+oJsO5QXXP4H1M3XJkmsqUsW2ZcKHFxQCl+hiwDs8Z6uMAM9nunFxpbY2nePegjL4b/1rv8pXexDctgrjWJd1SCy3rd/fplUDMrYErEtjyoHg6bniItHStoecyPsiOjTf1jPSU/rueXZG7LxvWmRc6spyYeVmyvnMDhP9n1JWduaCNVotkcqRnRQaDcKUdA9kGsOTjT7YFWk/CwHEq2devQidw3e6cotfg5qS8dL++hkhpzM2FhaK36lbjEIwIZYvEmIEQOeyCHEETb/WMZOtQmnimei+q62VIk05PMVII+fxIBdRk2hZyKsMcE6QEZ4C8oGOOLm/Tcjgl5nPcdceEChQ4WbIzQ71mMGAseKOswZGJMpoAyJf7dw5gC5nMu42eOEMdbQs/+2Ox1n3iBgjPloFZiMHdwFMvumcuMrvO57KljaDR91j8Kp7eGRe3HCyK2SEDVDU3rIudidwFa106xYTFS7YSCH2A2ZdDndnbyX9fBE0t+s2F1S8MHjUxxPtuvX3dYJn+G8+MPwDybbMszUGrYnGaXCJagaeSh3H4j7FoADYCzm/x/lDa2SDuA93Wir3vb8PSP8yvy7e1pIHOwvBXO7jsc1F3IiewLTnTM/EqbOlfbJ59qAE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(38350700014)(56012099006)(22082099003)(18002099003)(6133799003)(55112099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f41TUhYEF9Itm8b9npvKzA6L6XfReJXoiGI1MP2QY1RvB8GbRicO6ZIqqr1G?=
 =?us-ascii?Q?z9myBpQKUHydfAv4KL7V2BSZFQ2GOSI4F4I6cxNizuXk7dle76uoIiPDkP9I?=
 =?us-ascii?Q?GbFuBaqWXl9EFDyddxDC14U5PGg54J9p50n0ado/bLlRT4y0j209ycD23Uk2?=
 =?us-ascii?Q?5nCmjN2lYIxcg9du+/DRho6tlpON6M2ItXaJGgV3E9fM8P5O1RVJd0KF2MTm?=
 =?us-ascii?Q?t3wft1R0iYniy3OHMH9BRjQzIKo4NFIuT3PRmqOIJXQ3vDmNYy6CI8JtMWhr?=
 =?us-ascii?Q?dqe8HrMCG+FZuxET9ETSDfZ2Kcr149o/qG1zwgx3wm0iNcnpfTEPR59B5zo2?=
 =?us-ascii?Q?4RKgEHfTTBcwT7vG+rnjEgPZrDuulKqVOCm6rztHPptRFZ2NT4UfBqDJXGjd?=
 =?us-ascii?Q?XQ5Rsqe134qVmM0FM8wAqnhT9qkMDBMWuJzeFIMawXx8xqe7AV2LXSq2oXfr?=
 =?us-ascii?Q?IeC16r7KeAO6776OGWvAawbrKhb3PY0gFO0S9MOCR+vG86CXjBnaWTKNnrur?=
 =?us-ascii?Q?f6ojeFJyp6TbrVR3DeKZqYbmHYNmH5IlbgLd1cvNqLIzj086YHzdxjsetx5g?=
 =?us-ascii?Q?guV1ANWlH8DmwbO/dDaIMyXTpvzc9DvGNo/AD6Dcr2F5Nq8vu8QBUP4FxnC1?=
 =?us-ascii?Q?tvjVSmugJjhwSj9K7VqcB4zqijpd22zdFrWBsoy2aqUa6a/89GKhftgeIR9Q?=
 =?us-ascii?Q?IcLyG2yBEQlzRbz7ERVzZdDL+Q9r9QG7SBLW/zGF5HdhZtF6k1g4ELROolHy?=
 =?us-ascii?Q?iTEHKhuntDqJ4semeZxMjYXg7vy0Vm26qL6Y8sxwwt+1jRn0CkGHom5QV4oo?=
 =?us-ascii?Q?sGCXB4l/mxgUMRAefkOG7T6WFumFLhgS+GnIFNQxAkFLvPi1vF+jV7WckeYi?=
 =?us-ascii?Q?xg4DySb7K3v1XJ/XJgUo6oc16rNdQF/cKgnKJe7ml+MQ1ZW0GZFB/4iK189P?=
 =?us-ascii?Q?IAMFcKhZZhXmATB2XdA6VDWAK8T2RZcZSc6xcp/65/jksSxwo+R7aGERpVGH?=
 =?us-ascii?Q?DWFqQeUPLGenumv/ziMgE0i/rS+NkS5mEmfMBpxH/tNkvR9t/LyR0WqKPrS7?=
 =?us-ascii?Q?Yf0URukZ4/bNwIixtayeAW0PsJEAKBCAica6UCHwDTLNyNKt+K7jNUtf8Kmg?=
 =?us-ascii?Q?yIfHXBuSrPEb1lW2w3jrO55QdQayv4BF518CxipboTa96YldJ+6SCpvKQ78g?=
 =?us-ascii?Q?IbcUtMaObqrwW+GpjhkyRUERGUPeNsUr8gheiA8sXnUFkwdDUf/CNGquntAT?=
 =?us-ascii?Q?FsgUikD0f6W5XBjeWi9Im8FMSJaWKAE4ezouVo3DGBIbrZvyStR9ubcyy86G?=
 =?us-ascii?Q?noqEo5oMAXn59Y5XGbjaloNSRgxD8tFVKnse31cTXtk7OtrqGubAfmSBR5MF?=
 =?us-ascii?Q?/hXqTXCXLr/dnRKWCBLoEGbLlmAjs+SQI3fq2WBEP+MWIrBwFbbU9lafw1WY?=
 =?us-ascii?Q?AAf+jgUcktxfhWpXgBIrD6RdxaKSVhRHJwylvIFHehqtD/ucJtm1zS0xxO/9?=
 =?us-ascii?Q?R6kWSTjMiBeQEdGwiJrSlRmJESXBCculKVK1QFZIiMyiZ8pfMy3F4wS9yRxx?=
 =?us-ascii?Q?ZFan1Khm5yb8Lbyy0fe0YpuLLyXODnsPV6aBnUlBQLC262ESKi9shnKsTX4y?=
 =?us-ascii?Q?+lwrQLcte8XGuiH8Vm0FX+uPjp2Dy2k7C3JdbI+Zp493nKaRtzh0kwn42/vy?=
 =?us-ascii?Q?BkPLYqpbm1eEgMrfUaoqRDikaw4=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4752ba4c-ac95-4c9b-a6af-08df5d2b2577
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:00.4429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB1859

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config files supports Include statements, which might
contain globs. If the glob fails, we now emit a diagnostic message
prior to exiting.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
Changes since v3:
- None

 mcstrans/src/mcstrans.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 36f4cd60..1064f9a3 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -764,6 +764,12 @@ err:
 	return -1;
 }
 
+static int glob_errfunc(const char *epath, int eerrno)
+{
+	syslog(LOG_ERR, "Glob error on path '%s': %s", epath, strerror(eerrno));
+	return 0;
+}
+
 static int read_translations(const char *filename, process_trans_state *state);
 
 /* Process line from translation file.
@@ -858,9 +864,20 @@ static int process_trans(char *buffer, process_trans_state *state)
 
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
-		glob_t g;
-		g.gl_offs = 0;
-		if (glob(tok, GLOB_ERR, NULL, &g) != 0) {
+		glob_t g = { 0 };
+		int rc = glob(tok, GLOB_ERR, &glob_errfunc, &g);
+		if (rc != 0) {
+			if (rc == GLOB_NOMATCH) {
+				syslog(LOG_ERR,
+				       "%s:%d Could not find included file %s",
+				       state->filename, state->lineno, tok);
+			} else if (rc == GLOB_NOSPACE) {
+				syslog(LOG_ERR,
+				       "process_trans: allocation error");
+			} else {
+				syslog(LOG_ERR, "%s:%d Error searching for %s",
+				       state->filename, state->lineno, tok);
+			}
 			globfree(&g);
 			return -1;
 		}
-- 
2.56.1.windows.2

