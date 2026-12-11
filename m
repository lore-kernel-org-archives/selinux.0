Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024466;
	b=qheQRi+//V6OPtbapiSqzOGp8+sBKLsi1wj1LJhv6ze6BjwDn5rLPd7PvRl6kNxnWbed
	 c0w0ihABro051yglzhfFsewoEyVKJ1Yf7FrYt4wz/a3MC0oGpPqSKaiaoxV5hfRS7Xu/v
	 aBX07E43MHj0l8RHz1ohpdhmwZalhzgP/sidODBaAnFOASYQ14LVkURFP0bWe+icdOxyT
	 J+llP+ExzlIDWWZo8Q8XFofmm/mImPdWMSv/bd3+epmdvPuI5cCsyXwpJbBx3t4k50iDS
	 y7xv9ceNW6v/rMreip42KWbaVg+m86rEUYV2qJVGNjiWV7ppNIZivn0tH7H5IdLWUWg==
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
	bh=m7mGeGBiyRd9DwrUr38kaS8KFyB0dzsCpiF6xR5iDF0=;
	b=1XWbSjPe180jkh/Yx/PjfxVNyPpai9xTBhPKQwF7gtVKthIC5q4+9Xcs/nyANR8drrMr
	 539z6h9e+swnkdVeB9zFCpav6HpHW2exlSYGLSLPOcVHbIGuupsDUh7+WY5x4nKZwnPnE
	 pMl0MVz/jY5KjIjiUqkl9arLNmuRen6hPIiNSVPMUQ56MRW6AP4kq8I3Wjn+ldfL9aAlQ
	 x1rdCxsvooygwCGcgWdd8GuQ0eHmfUN6uH5UH4ByIf7FOd8KZ0Z52Er9AyBJb4/B/hmqN
	 tK+4cn5D6dWqiJh4pB5zN+TqaSPFkg4zafKeGIRQyPxmfAFlyTfbJGrLBuhu0L5Sdtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=PI3eVXrN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0075.outbound.protection.office365.us [23.103.208.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2410606A329
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2410606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=PI3eVXrN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=zwyQFw/fWkAx369RNKI97795K3mzs+nWLGePryGL0rxY2aJBbuRa+6IdeCmG0yBM5HSPrXwHml7AWqfdOYwLHNiNw+jm56LKn9lAZ5cPOF4oGV23OyTZVxRy0q7yp9Z9S7yPEvOxtQgrWu8/8QvrN1hi2/lc6S+yuj5jyB4Y8S6deAlMfO8N9MtjNxf2FaIajSNX2epDBiAq1ZVyJeVZOK9S8giaG3/25Obu2TAIVhZzx9daNfpXaUC+ywkrl0PMgL8K5vuEQpYXF/dm9e9NhOhR0rtITMYgtR8U8bxsNvIkPkqsgqeFdMq5soZIKdKSa3BFkZ7pB+8UoMXc2maYhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m7mGeGBiyRd9DwrUr38kaS8KFyB0dzsCpiF6xR5iDF0=;
 b=1mTm3nQn2Pl1ZT9Ubp5UJvSMbb7MtTejLELZ+Bf6lLxK67Ek0BSUeN2Y5TM8KtLUCMXUrgVjRbDRLXaClg+ATOWwGHlDGQ3E0weYtDXS33utCO9CdzalHZCPWuBjre5rPjfXaYdoVhN0JLCZ5WSjg/A85vOMb1FvofTZhxWdGK89C8u2EVl9DxF5ogogV/r+CyP484/bK9tWBQP5jkgOwSErlH1sYik3e62hWUbasQ8ifA8Mv2jMieNuOQcBaxcClkSb0YC/1A/a0BNE4TZW5sdOoOB1oHvjp5wJnRo+m5s0Qnqh/zcnf53FTaMAxljeUv+wtG6VxOBH3hNv+Bp15A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m7mGeGBiyRd9DwrUr38kaS8KFyB0dzsCpiF6xR5iDF0=;
 b=PI3eVXrNpfsg4j8NP7BJ/yhJUTldACRQCKD0TzR7a2WbV+I6qossW3ZJ5jHWWaH/7Rr8gjtjQcKFcprenWTSUxlBtvfDZu7NXlWdQm9hk467nrx5IYMDeA5xpqVJXIHKV0QBkJJ5OEqU5lx4yG2ECM1aIpsGHnPevsFZLLsPz5jA7JJsGRvt1bSi8EDJSUrqaTLr6nM9fjfbNLbHrzNPJkwAiY85y7+wtCrdy64ulQRzi1dMrNo8uTjxhxs8t/CL//5jm69S94ccMK9pGsN/x5o0eqcR+sMg2b1pKJJ92bw9amNiN6pJDuwfOeVzNuY7WsAm1x2yIkaDL7bd7TN+cw==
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
Subject: [PATCH userspace 5/5] mcstrans: Support relative includes.
Date: Fri, 11 Dec 2026 16:27:13 -0500
Message-ID: <20261211212714.1174-6-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0007.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1ba::7) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 8e1c11e4-4b53-4524-d1e4-08df57cd9347
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|22082099003|38350700014|261021123027099003|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	toQocrJ5Fff1WaA1U/l/pcAuuBp8adu8wODN5iclMKdrYakdvshIX7odQA3Oz4w+oNeBT+QpB1qzfS3goaRidBoDwGvK0o4lVUr3VQ7x0xBY48k8QS84e3Xf2Qb6irX4xv0GfLbxR3VgvYi+7s+pgS6QzwSXQnn9rEJg91GTs8kx1JwFgBojQ3daYCoG0FDGHwmhLrz9kTV0ByLKeuMnVT9IbUwWxp1zTmut8/Ve1r/pk9VXH+NHNmlhlzwcFv4YnajuI5CKKI674pjtgbq/hg5wPVg7QmQ/lEfB4pOeEWRdceyrxXQ7/uD9RnaOE7Gz4Dtn0aRn2Vfh46MzbkwBBBsO7FE9qMBWEnsQ6wlwojqFhAq9uWZVDI6CpnjItzwDzQaPuZlA3V+FmYXFiKe+CGOYjIPG8dSFET7IwbeRw/nydm67cAbny+DjOo82ffcoMgtabhWkv6h5Lgzx9pHeJPj+kfyjyqSnPujjqZdOtCUgMOAaV3PYitNugXRUQtcLATl6hFyoq5/fM+UUIoQBmokzWgUu2EzGE7rPQYpnTox+AS53/nBzpapF3QUZFz1zC96nAWtU51tDvwQ7f1A03HRnzpl5j6dtvtc43dOFgYueOihZ7VryoRTOWkn4JyA7t2DjPYMXvTbjf9TC4fKAlVmT2RsaZtCVFQ01YqDeTC7PegcGEZKaVImeKCxVfGSg3NooDCdVecui4nyFfgHq/N15PvjPW0Njv/1GewICbV4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(22082099003)(38350700014)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PJp/yo5DNxThsN3i8RAKrSUZfMhLWLhIuiATS/nIWeqiPLEp6SjZvy3/bO9f?=
 =?us-ascii?Q?Dr76oYfFYKCLwk8NAPEoN3hu5AXb2a3wXHCxLx1DLCUwEpnNfdRDhAgmKrj+?=
 =?us-ascii?Q?+/+SIBgejJEmMXWtJj6OaNC3oGyS2IEYHk3NIBmRnuQaFxjdyMPRLsdRgyhH?=
 =?us-ascii?Q?kayCvNdmWTA2TrkBxFUccpmmsVT9EaNNtxytLj8XEHW9KhmWyuBSjrtcOBTD?=
 =?us-ascii?Q?oq/P5wo8TAos/EwtZ/Kuj8F06RRWKRWS4tgEInP/sKotbUEN/WsAudchi3cB?=
 =?us-ascii?Q?G0o3ecc6DZuuJ/NlwjgjMpgh+V6MukAjBz9NjMWvlKOOWkIwG6fxpx2dwV00?=
 =?us-ascii?Q?kteSHKLuNHam+xVyfOrh/IaDtdPKjsWy0jux5wpBGBuvyMQ8X9hzs9GCfuDr?=
 =?us-ascii?Q?ThQEmg9QhSGuAdJIWWJOUfq9wSvBlF/moNrV0Oe/76aPbXtKNuyu6KNpYa/m?=
 =?us-ascii?Q?zUNdhVFa1MIsdqX4ICacJfMumxWmXjCHmlYF8FV/bUBUSpPj1paqRGgrfep1?=
 =?us-ascii?Q?3iiVztk++Oyq9exJWyNLOu0ZeIO5eXwb5EWfqEN+dsIXpWZN+sOget7nh4OE?=
 =?us-ascii?Q?34oU5XNGVznuLijPPGK9Eky98hW6SnhULqAEGw3gSPfOIuQrGYz2FFQgiF3E?=
 =?us-ascii?Q?zRa5IbQbyXQDg53kUDraA8H+jVvkgq+PtGbwV/oBPTvfzNh4qE/fnc0pnhfr?=
 =?us-ascii?Q?PQuqi1pJ4odBMDmwhhzc3nhOD32vV/LTI/uGzdDsGUINBs/uwJZnRXUnr/1V?=
 =?us-ascii?Q?g3cWD9Dyu9rfMTmLrvEqMREt4mv9+nH1L8OysCBHqCfoRnWEB8XTr4B3afK+?=
 =?us-ascii?Q?axuTdhEwwrxwerqu3dPfEmJTmYyreEc134TBubFhP5pWmcIBREG2L93FvJJu?=
 =?us-ascii?Q?Cxi/Z0vcNngfNupTpUzUuAhl3RXGmZw26lPJFTIGylzN/2qmCy+F889/RyJ2?=
 =?us-ascii?Q?JJ0RiftdiVnUCOgelZqY4ujiGEex012TIsMFdGxMM8X5hmUkqKxtry+Ydqv4?=
 =?us-ascii?Q?PccvuDAwNCfOL/yob9Ltsb5DO9vkyAsJ7l17mgVCfWI1H0TqqHk/GLg461Lm?=
 =?us-ascii?Q?fxugMxgmzor+JhGNKsP4iOPzmMyX/jgVTqBgFjldCNCtZXou1+UhC3SBvrub?=
 =?us-ascii?Q?8SWk/dwXkEO7l7JbFEdUehXMMCIIlZr2Uxj9+DG7icyTUh2i2HW+xCvkgZGk?=
 =?us-ascii?Q?ispFcghIAvPIwU25lV0rgSCB5oJFUNQG9DT2MV/xOqdunkhFHDaftA0g75hZ?=
 =?us-ascii?Q?a878DHVs9xZiIRc7ZTNMo1VXA0Mg9og/VfIuAgBHeD/3UBLPJSX4hbhaVbzy?=
 =?us-ascii?Q?P6OfrvFwmIogy9qJ3m0pxW2O7pxnFnZp7cWra7ujWlVn0Am7c5ipTprDLK+z?=
 =?us-ascii?Q?ae29xEfpLGp1ImDz4r495LDcMINGAO5VMHfaucl2BYCl4BKUn/3em4I7MCUw?=
 =?us-ascii?Q?c4O0JWZQei9Lz7LQRpLW6/9biUwwc/nPsvq751OPIta4XGWIWEyouLRKFSoB?=
 =?us-ascii?Q?nwDgM+VuHNgNgH0xNNDZgV+M+OJ7slQnJ0gUqsxrFXXmQaijfC9N+IJ1TV1L?=
 =?us-ascii?Q?XtKxoB/vY+hYtyGVj1Mhd4LGUl8J3OimORAYCakCtOYS6Tw4tuCNoar1/qKk?=
 =?us-ascii?Q?Zr73KIiI59hT4g3v0XM78VObEV39m9B+W0/wQchVOeVUCaiCGW8+lnEZzyNQ?=
 =?us-ascii?Q?RFwVx+50mBlUdo0p1yZ7N4mUUhY=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e1c11e4-4b53-4524-d1e4-08df57cd9347
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:36.1936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Brandon Sloane <bsloane@owlcyberdefense.com>

When parsing an setrans config file, we now update our working directory
to match the location of the config file. As a result, we are able to
handle relative includes as being relative to the location of the file
specifying them.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/share/examples/nato/setrans.conf |  6 +++---
 mcstrans/src/mcstrans.c                   | 12 ++++++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/mcstrans/share/examples/nato/setrans.conf b/mcstrans/share/examples/nato/setrans.conf
index 63251849..c0e56d93 100644
--- a/mcstrans/share/examples/nato/setrans.conf
+++ b/mcstrans/share/examples/nato/setrans.conf
@@ -16,8 +16,8 @@ s3:c1,c200.c511=NATO RESTRICTED
 s4:c1,c200.c511=NATO CONFIDENTIAL
 s5:c1,c200.c511=NATO SECRET
 
-Include=/etc/selinux/mls/setrans.d/rel.conf
-Include=/etc/selinux/mls/setrans.d/eyes-only.conf
-Include=/etc/selinux/mls/setrans.d/constraints.conf
+Include=./setrans.d/rel.conf
+Include=./setrans.d/eyes-only.conf
+Include=./setrans.d/constraints.conf
 
 # UNCLASSIFIED
diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 3ed616b0..ff091c27 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -31,6 +31,7 @@
 #include <pcre2.h>
 #include <ctype.h>
 #include <time.h>
+#include <libgen.h>
 #include <sys/time.h>
 
 #include "mls_level.h"
@@ -981,6 +982,14 @@ int read_translations(const char *filename, process_trans_state *state)
 		return -1;
 	}
 
+	// We update our working directory to be the location of the file we are activly parsing.
+	// This allows for include statements to use relative paths
+	char *orig_cwd = get_current_dir_name();
+	char *filename_cpy = strdup(filename);
+	char *cwd = dirname(filename_cpy);
+	chdir(cwd);
+	free(filename_cpy);
+
 	state->depth++;
 	__fsetlocking(cfg, FSETLOCKING_BYCALLER);
 	while (getline(&buffer, &size, cfg) > 0) {
@@ -997,6 +1006,9 @@ int read_translations(const char *filename, process_trans_state *state)
 	state->lineno = orig_lineno;
 	state->filename = orig_filename;
 
+	chdir(orig_cwd);
+	free(orig_cwd);
+
 	return rval;
 }
 
-- 
2.56.1.windows.2

