Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920460;
	b=r0M69yhUuNTsOnqUA3tnQDVQtYPjq/6DMvqUzWlabq+E1co46Ce3QmuK6let+5HTh++A
	 Ohyhy71Dm+eNmO0nc61/6ONvcGYjf+4NepjILDieLToyEp08cqRgnCuryiU+PlLmhrgxd
	 HXqpmFfUtpq5/muK9kURwBQ3qU7VoPKQyZQ9PMkG31dT4p7U7tzInh9EDFrEyLmrKa54/
	 bFLfXHrEh+1pwMNT2xAJ7o92WjyeDQjoch6AEC0TBsXADy1qJXnlVVcc+eEBVfhCR9zTC
	 JrQnPBO/U9LPy/K6rWEkukPRqKFEGTVH6zgDQ3agAo+I+qdHsTCwYlqMlOxbd7wibxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920460;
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
	bh=590YBSDIK9O1PGPvkLXkGwJ0pBxpwQD08zhK7olmuOc=;
	b=HTeiGkQfTV8t1C47eDHaABkCv/EgwFi/C1simWkUBXJmrduqwBFmNHL08UuydHomZEF7
	 EBvzTOyPsGyTjt+giZN7AzHfJV1JRwqZkIXEYOUQ4DBaLsq1XlQXvyt04rqy+lUFVdjWD
	 tPW9mQpJY7zLGUsqHtQC2z8fs5RFUC5LP66UipsFRjKa16qwGYbpMUMzyYBk0aSaLyfqs
	 iATOxP4OgmBHLASxERGnvIAIYh5QIk3j7f9Mt5smTicHGi9XRMUZwk1IycFn+5Bsfj7dS
	 OZZ5NqrVwoJBMoesjHopBcD4+aVhzrARECwYomSfkxCnQIFAiBjf+RhaH2P0xtmVXeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=NFfQNTee;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.87
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0087.outbound.protection.office365.us [23.103.209.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BD3606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=NFfQNTee
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=1gtZ9lhQfnrmmHPYKwRdUFxnamiG0M6TKi50PjO6bMqo1SbzVUV0yOnOb9bZ/glBoLT13cRGyhSuQTx3eVb+dw3oEsSm0H6o9mUx4FmfkD34O1HaKo5uHxj5qVWsDXr85NX3qnZKUvT0ogkpEsLfz7ZEClfJ7nK8SZhCXmmhbZZ08e+0ZbVOxFeyN56z5rfkkrUP3wryXM7D/WgIpnVB9hDjncyrIVlJZah2Cxng2ONnZiAbhduVo7AE09+iAEcLCyofIshyfdPC1k2LXZi0j2+HQ2JFk9u08HsdhZYehToLgxLGQlodmsY9Z1C9VyfVOrdkAkhFDdf091AwfOk0/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=590YBSDIK9O1PGPvkLXkGwJ0pBxpwQD08zhK7olmuOc=;
 b=TwGDqIHlpRaTcdLXNNwlyLUfghNNa/WRmWKcUPCi9atCUh3yAjpKEq7DqXUu8Kl2beEWQnWl43OeOHAoXmhHk5ktJJ3MNriTC4hx53xzPKOuxAsQcohUhJHci+ShYLAgsGRSz+U/nllNh9W4stFcaUq4qSSyEPx49u5y/nSX6MoxKrsJ+rMeKgCv1TI1iwF7fcgbnXt/+sxVHUm/q8o2g0lyYZO914DZEM19vqI36w6cwvjWHwb9FH/47PaiZ1y1oYZpVGDMZN+ElQtd54kgBjmHaEwArA7RA+FxLlS6wnG/Igh9jNQnMx00xjoF0rd0tAz5n67S+M5zwqK00it9gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=590YBSDIK9O1PGPvkLXkGwJ0pBxpwQD08zhK7olmuOc=;
 b=NFfQNTeeAGfEANEPOQLbzz3PfXp5PoOCqAhYCtAa61vqNiKFTDgp4dAPtcz/gO7WMdZekL6yihIgKggrSH5Hz24osnkhqWT24hDjI1Wwby8nToTeYI4KVOLH+VjdrkF0dXkwyT2wvsroVzndqr6MinjUV7TTENWIdkfGu+iday78E9iryQyxRDdGfrBgufqz+0B1IpFz7J5dQ8h66yR08ECUsghGTTTztUn1VWtHs1ZfYk8mZPw3xF3aHgUz4UYi6ndyfg+6kWrRKzz0lpdMTqVc4P7QBJGzgmw9dsUMol1evIXTjI0h8DZPutP3ARU2hSvWf7SSC2K6RC4k4JVAag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BN8P110MB2498.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:4c3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:34:07 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Thu, 10 Dec 2026
 16:34:07 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v3] libselinux: Allow unknown permissions in permissive mode
Date: Thu, 10 Dec 2026 11:33:54 -0500
Message-ID: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0093.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1b7::25) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|BN8P110MB2498:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f4c2a27-2e25-4242-4eff-08df56db6904
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|23010399003|1800799024|366016|5023799004|56012099006|261009223027099003|6133799003|55112099003|10067099003|18002099003|261102123227099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	DZoebKkC1ixFU4BrsrzATktJvpnwoEftRaK3ot4DYX6MmG54y5yeM+rflsONrJsvR+dvMQejm6zSueLXGMvs8u765cwa3k8BBD2vcTV/iyoBxuQ17OMptLjnIrhfdMYKs1Um/qGhSuQ+LIXY6mI7ZW6Ip26V50nVP4R+eGz4H4WWQFThAetGFU/4+no1nUYYphh4B+7ZqGtt+6/MfrVrbOiK2Y9okHVaYjP5gYfrIUYjPephF6RlzZF0AhpKsDnMNjRzZYQRxhzw5JQvoxETSNTmu/53n8QWHjJ+2qNvHKPtQ0jlorrHMSmv3IvCFQjaY8HLKGPjqwahAfwlrpic6VtSYO4jUJ97qoI0y8dJ7e9HRnf5z2PRXwDc5GAwFBnqYpbzmX3sKp94vUKcBk/xadAsz+zmPLFw17wB1BLIHrM+atMuBQAIOHHM3onESYsB191p2MA1jXFyl+7J3iEwiGyrK9E4/UAJgE/1Kgv7rWUed29t6xAOP+k1WwAiaCSHB9nMlYqobGD3zaIVh2XcnYumJO+4gg4gTDh19Vas3+Wh5WBAczDVGlai35it+ntrd7Psd3hKnu6XTDSYKKWFdQPmwr9nWYlbr4PjV7ho6GJgog3kltpOsr45soV2R0XO+03Dx6FUeQn/LS+LU08U0T6GkUbvLv0amdRHAOoc/CUACxRxb+AMPs02ZW6wv0o2P+Y61P1MuvUYbgRZuQaxLk0Al4luDdZhXs4BEV0+51Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(23010399003)(1800799024)(366016)(5023799004)(56012099006)(261009223027099003)(6133799003)(55112099003)(10067099003)(18002099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zrM3/Fd6xtdFT9B8q70GIaSiSH/mPxUVeqPryPm81RiUo/z8yhl7j1ijR8oV?=
 =?us-ascii?Q?wG1nLowgEPwZ8HhnndWFGberCih6Hx+jR+IDvYNZM/FG6qVa1v+v4Le0vEAb?=
 =?us-ascii?Q?fwrQZdf4ZytbGsqY7eL/mE6QB8WBMIRoB5XvWdvXwEKjtXtIbjKzYokmG4pa?=
 =?us-ascii?Q?VJ5EELCIv2OnGR3ainPtildr5xfBvjGTpRKshT+7SFT0RPa+TZBBlog/+VkG?=
 =?us-ascii?Q?4Yrrn00p6t0RgZXeJtzw1rt0Vd7Juw+E71hrkCMc8QmeDcnbUPR1UYgUdX6b?=
 =?us-ascii?Q?dQT4DAOacwAHGbMDDTIMSMAEcp+DqsEQMN+T2e3U+OBrrrO0vtY5rcvHuT9l?=
 =?us-ascii?Q?zWKdSEi6PFaB78E/mKP+vO7ZIwriFDjE0S/uvAcAvd2bHyTk3BQlXk+c9yo3?=
 =?us-ascii?Q?2FcS254i3IewarTdtuRksVUQu+FDCvZ5rR52SMNruvwYIPmCi/fXoYRUXeZV?=
 =?us-ascii?Q?3FLftm1sRLMVw9fbo7SXBfSp55LbeGJ0XJjAhsTj4HDCBHobrXgPflgH2V3n?=
 =?us-ascii?Q?Vi/8I+G6lr2dxQSqhpa0maAGTLWsQmqEKdUL86Z3FgnaJs82/RG329cPf3NV?=
 =?us-ascii?Q?tfqGt1YIDdu9KHVu/Myn9dfLRZtAsds5b0rdFJ1JZDySW4qBiMUbpl01DUEX?=
 =?us-ascii?Q?XEBf1KhcBisCj0504W8vzFdVz3PlgyNhU48JN9M1nBdjLLpf/oxvCy9yl06t?=
 =?us-ascii?Q?hogjrqd/r34sOGqiE5n7S6L8qthpGFvK8sB9sb6rixW7dO4/6tJrNkdeyqMQ?=
 =?us-ascii?Q?ugX9cbduJh/6uRGBiU596HakHwR/RAfjc0LvNgi3q5FdKdBlGWc6F7TKads0?=
 =?us-ascii?Q?3EA8TkHC3wDr9elO5xUFkeAAvbzDFP1QfNxmrJZsXWNL2pAqB5GZ10Ps7rul?=
 =?us-ascii?Q?YpKQL1bpjgMOFWhA0vDJMCP035mMKpIcsdNO91LaUG57tAMQ5WWcnmU/WldV?=
 =?us-ascii?Q?cLgimeZDwhaSfzFv1BokjT6ZY3VRq7xY7GTMREh8ij+OzPJw4ZK/7tWr86zB?=
 =?us-ascii?Q?ZKkmRayb951O7IdDmQAgrbGQfCGCU5uGU6CixCfpTi0ay6d/5NxAQMH6roOK?=
 =?us-ascii?Q?aRUj4nAuM/mIonMOXb758yeS+aYRWa0uKQR8HhjZhGyv+I7Io3NSgGy7n5Kq?=
 =?us-ascii?Q?oGLB86NRC+2iLCJynAZQ/X5BCvpwySokZSLA8d5/khjG/VXmJNVb72VJG05W?=
 =?us-ascii?Q?xh6vHWZBSV5hpO5+x60/nvf58Lg65oUb9cfEIPRhwYa16jMXtHQzvsByzIGB?=
 =?us-ascii?Q?o9VX80Bj/2Wu6+eh8mi/18lCu9UZysIGoiqt+ZRAc3UCmkTLc+vtrYWoogG/?=
 =?us-ascii?Q?f+ASXNiGv7Ko4riJYyXrAzoPCTnUXTETz1IGJHEADILkDlsbbOZtHuSSqIOL?=
 =?us-ascii?Q?PtIm4ewYP+eTh68jlk+dLtpTSambRZ8KdwwIJCmthchVzL01JDg7ptyZ0ilh?=
 =?us-ascii?Q?Vwa01iXSnZZVSPTOTwD15ca9AG7xFukH1ajDPYWXlyH/KZsG3ZnyDRT3ztVY?=
 =?us-ascii?Q?5ood3q3DHZN2LixAheS1fPO2CXWG7PpZLaeOPnQN9TVpP7tEnKojjuYdL21Q?=
 =?us-ascii?Q?olyOyrfK9U8xa3c7LSKJ+a+p68CZ40cTbxFolo593TghN5poiw44F32VUoB5?=
 =?us-ascii?Q?R/Hxa/gvyxLDgKcN1QrfuVon5xD9hqL0ff1sBJHeQ+pwjIanrol2INTjP7b+?=
 =?us-ascii?Q?sOwnc3M6a0I4O0q7khNgLbgNeCA=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f4c2a27-2e25-4242-4eff-08df56db6904
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:34:07.2820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8P110MB2498

From: Brandon Sloane <bsloane@owlcyberdefense.com>

In selinux_check_access, we first check security_deny_unknown, and allow
unknown permissions if that is not set. If the permission is known, we
proceed to invoke avc_has_perm, which handles permissive mode.

The above leaves a gap when security_deny_unknown is set and the system
is in permissive mode. Under such a configuration, selinux_check_access
would fail on unknown permissions prior to invoking avc_has_perm. This
commit updates that behaviour so that selinux_check_access treats
security_deny_unknown as unset when in permissive mode.

This new behaviour is consistent with the Linux kernel's behaviour,
which allows access in permissive mode for unknown permissions, even
when deny_unknown is set.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 libselinux/src/checkAccess.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index ea5bb20c..8f8739b5 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -1,6 +1,7 @@
 /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
 #include <unistd.h>
 #include <sys/types.h>
+#include <stdbool.h>
 #include <stdlib.h>
 #include <errno.h>
 #include "selinux_internal.h"
@@ -18,6 +19,13 @@ static void avc_init_once(void)
 		avc_ok = 1;
 }
 
+static bool allow_unknown(void)
+{
+	return security_deny_unknown() == 0 ||
+	       (avc_setenforce ? !avc_enforcing :
+				 selinux_status_getenforce() == 0);
+}
+
 int selinux_check_access(const char *scon, const char *tcon, const char *class,
 			 const char *perm, void *aux)
 {
@@ -51,7 +59,8 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 	if (sclass == 0) {
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown class %s", class);
-		if (security_deny_unknown() == 0)
+
+		if (allow_unknown())
 			return 0;
 		errno = rc;
 		return -1;
@@ -61,7 +70,7 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown permission %s for class %s",
 			perm, class);
-		if (security_deny_unknown() == 0)
+		if (allow_unknown())
 			return 0;
 		errno = rc;
 		return -1;
-- 
2.56.1.windows.2

