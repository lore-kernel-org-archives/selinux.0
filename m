Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835200;
	b=HYBSFDwtQ9gda6LAGYsEowSWrAzsgr365VkQB/IYvR+WWT2eYN+0l/biWuHVQy/gjQ/w
	 kR+DWNurPAqCnEYv0mCx8PM0MZZ7X/CARaN/4w+mq6Y6sRUq64MEWUuoqF5DK3kr+9UCw
	 WlJngBGTUJICatLRIu5iCjkIcp3AnIhuxMm9dSErbADxQ+QHYe32BXEe80WkJJEpSUERF
	 C423mNcKYAMg3D0hyS4j99+t//8tRaLnhhmNS8z8HfVB0CXlXtrL5mcW/b9S49eA4+Aev
	 jW/NtK4tbuPZATuz5Thk99HRcVHqJ5zrcbNXnTCETNpdJVe8MHuoQcWJ9sYrE2wT+kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835200;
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
	bh=Qx8PmnIv/CBGYyBVqkUi8P/XMmQg5EfV6aCrQHiGxGw=;
	b=iu/lnhCQ8aTw4dfnaxHZ7bhjrmAS7/JYDG3O0QubX88VxBXgu8HGPZs80/uT0mt9hgT2
	 /sN12KUtKA3FESRk1mht210MRED9n4InwlgauV+aBg59AqN/IJf3qU1ag7/yJGrbMLIzU
	 vV964fxf4lfk7NcjHBoRtnvLWfOaFTFP0q0zxA01pBHBROZZPdrxkW5+vWPdc04rjS5y6
	 KybrNCIpBXdGXv6o3Rx6VtZHDIvltO/e3UiJgL+7WrowBA+HLvgN0ELg93pGxaBE2pF2z
	 dh/04KBRwBfW0k7EJCZCe3mR/MRPj8SB/T3pleynTpT74184Do2LvhtF4rhqZKVUKCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QUoSZwAF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.65
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0065.outbound.protection.office365.us [23.103.208.65])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09987606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 16:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09987606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QUoSZwAF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=jR+RRozFOXHXUPwOMUaDKla+mP4YlwyAA4kvMFueB/l3xc53R2+GfsyhnmkIyfCIT3cr7Ng74EtfFuV/6W6qEP5avXraZ35HH9ZYmLsAlzT/hNovpmmOx8pAxPD2VZoKBOYHjrp61YML0m3faX62wzZ3HgO0RI3m+3NsJD+NhcSBgmmL8nT/MKAPJbQf0ztU9wYzZi2O3Dm/6kqA7srIhrq+LyIVACaDcWCjYHjA/xc7YdISWuWlNwcmLkSwxhUSfzD3cHbCHIS+nxWMTYQqKcDyMqdKNXUUMqhyZOXOzP42jyDD16JA2zGZfmd08BewiGId3pdNIg/ZAwfaSLWv2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qx8PmnIv/CBGYyBVqkUi8P/XMmQg5EfV6aCrQHiGxGw=;
 b=f09WV+Zg29ttXCTqVsaDio4y1raxRWIxJzI7yHlfxCHDiUshnHoslJUwOKKkQ1/IcWogJz1TERuX7b6xlDr6IxqzQeHTeqEvL2JL4ctSuu1qIcNHbvlMNWv1bhrex6BwlkF0gQLUXwgBmswQDHO7Phg6dLdV77YD35Oyl66VJloIm8JAB0Ofm6I2VL5IIubg9fw9V8pcYcnNNSq6OF0DK5Zh4TSh+a41XuaXGJsfbITyfNX+dDJP/Wf8dFbjYiMtZwrgQoQwp4HksGP5cQmB0BZkgAzdoJj6ImBgSjToTRXktHMNxknOnbkskxR5r8ydrzBxSm36ifUBwzRV6B3WeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qx8PmnIv/CBGYyBVqkUi8P/XMmQg5EfV6aCrQHiGxGw=;
 b=QUoSZwAFKWeZVZLUbV1D2uR8VT4KZZ15ZfVwcw6Dx25rB/AxRXbstcSei65I+UFavV0JB429cRiANtI8bnDBMMb4ZLmb5zlaijbamPEsrjKAZ9abLXIKRNwL1LpRw/sziB9seDygEo9+e+sUjBNJNOko3iNCBgeylCXMbQSFsvsdCDnPMCBBWHWJov2xgbPOS+BbWTUeXWrji+4FVl+6JjDc9MSKIdxZHYAaWT9zkFTkUhTviDaukmvG6T5zz/McU0gcMh5CKQnpH2w+rDXUS6KrWQNPjUERkJPWKxwrv79hwCZ0cu8cZT6HPwg8H12X9Paj+2mv2P5SudYaHybY1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BN8P110MB2322.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:4c3::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Wed, 9 Dec
 2026 16:53:07 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Wed, 9 Dec 2026
 16:53:07 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v2] libselinux: Allow unknown permissions in permissive mode
Date: Wed,  9 Dec 2026 11:52:37 -0500
Message-ID: <20261209165237.2178-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH2P110CA0023.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:127::36) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|BN8P110MB2322:EE_
X-MS-Office365-Filtering-Correlation-Id: 50cd17a3-ab57-43f1-2cb7-08df5614e612
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|56012099006|5023799004|261009223027099003|6133799003|18002099003|55112099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|10067099003|261026121527099003|261028144727099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	Yms+VoekNa/kqPElQcZG9A7UYlNhjstlgSgRUo0A/QJzFFeKu5PAp5NCSTBi4AzJzW5GJdfbgVsXXTeq3azoaQGGo+469MkZbxMbZbtyxtLAWZLDIsvomeoybkRvd/6Uc7NcHV9lgz0CIYC6TpKp4xA/MJWJP6W+4rKfDSO1VqagK+LXYWxrFy/PhrYhPj9+xFtgPMg/OsqYq4LD4blplK3eYQomxH64ImywJJ3fC8aor2coCTMTvb73WT/EMSyclQRcCyWZfkhPHNTvKiFfRVlT307mx5STbswxWoAVEx1gj1Xd2SQEdTJBYj3lGHNK2y5qc5CDwjSsOZ7epIVpuLz4I+XTm8eWI6my5k9QVAnbgxf5bsahAPqvMDVff+zrlnc9MVSt6Ylweu2t23tz4GXxQJdf7cRcQeNYyzdgTzLFfxL+DReKlxP8eG1YzJPsgTJcCA5vQ+loDD2MaleYE7M09lPrnnaUaaq9yTYgwfgzOvJPQJGJH6xN8Ngvlbs2TkyYrILB3H9er1kbXWzaFCDjQRlTEanwxLYUKVNLGZXOCw4vf5zGgd5ExlpJBaCsZSbLw1h0Cm3kCKLizwucNnK0dugF7H0nfuFlLiRU3Ry54YTgdycbIcd1BA8wvG8AdhzElpmSobJNX/knumHo9ZN8yZHnmUMJe6Kb3S4crnofgnLepbh2Nzq4I8VavUm3T5xuANIUliETmCQbvtxscoSG6U1oNT6WOsBoWl7LDKI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(56012099006)(5023799004)(261009223027099003)(6133799003)(18002099003)(55112099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hjXBgamkI2zVgDjAJ9YGVN2rPBdHIdslFfmMNpvXzY8MF759iloqpBMtdUJJ?=
 =?us-ascii?Q?2k2UI5cNPGnnK4tEL9gIeOKjSpdMgN/axkMysH1E1qyXXurM9pWEtrpJXOg2?=
 =?us-ascii?Q?5lqqASdX0BP1Z19Kic8yM2gpgcubKawlWXNr1H6FolT8MP5dSD9h+ujw98ZF?=
 =?us-ascii?Q?QkyfbXDqxuRo/x7tgTtD+0q9XEeVoJh+zpogMy87Y7lPPRA/mWhIBgfKVVHe?=
 =?us-ascii?Q?zMqyWBRPxufFjrGlUhieU1OVWOuRY8P4XzNrBZE6lPsgG6CoCfAJERXSw0dm?=
 =?us-ascii?Q?MRVTSGC/v/TDm7uELlNct6IqU4vFpXO2Hf+/wMn53tGFk3OilGoK6FvUMwWS?=
 =?us-ascii?Q?es2SGTAJWJo2GkKPdiQpOT+hZRhFol4oAYQBv7jttSBLWzZtri+P/+rwudNo?=
 =?us-ascii?Q?nh+vm9AIZQr+65RuwInjeiNmY9KgDuc8Texxet4W3b9Q8GHpS8QdCNTw983D?=
 =?us-ascii?Q?3seWX5Z22Z98b8BH7D2M5dDMy9IC94ldfb1m3/48S2jyvhKtrk1QdcImV/KA?=
 =?us-ascii?Q?ahFm0SbvCIyzZCYvhSeVEH1l9GQyCTLGTPzEOJyVTnxv7pvI17wkerpyMmSC?=
 =?us-ascii?Q?BPye1bUpwgDuZBqQzqB67+zV+FJSAfoQiLD9fbhrrEg/Iw/dW1TYdN5cuK9m?=
 =?us-ascii?Q?Hbsn56iBmev5to4G1xcJfWiyfA9KX6SLNAnlgMyJgAJrjaHzavcYfdJUolr6?=
 =?us-ascii?Q?kTEl4fg/1m6gTIt36rZz8c9NxQoM/dLVD/vtakRFjzaSVVqkNxJF8gIgBumG?=
 =?us-ascii?Q?aGC+61kXXjFkrZG/5LuErlpTM576BMUQBcOB0X3nabfSIx5xSzwn+XFXn6kB?=
 =?us-ascii?Q?cjif2dX9bkq55v1QcD4/26s93bT9u2bEY5dMsfhBeX8LeBRjHl4na8BwQ6aL?=
 =?us-ascii?Q?LuWw42O3AuDhhs2t3Yot79kHmIfndU3HG+P0alDoAS0jyqzFK1HMw5BTrKiB?=
 =?us-ascii?Q?GisVCr6S10ZZ2VZrwhmvgNehoVgYX8we9kDLwWGm/bB+S3Ox3/jlTHc91mY2?=
 =?us-ascii?Q?EIN3Rrw/2RGbxaMerfv5NHVC59Ca6XffZIIKQ9Pm/9WhQmSwY96pNT1Fc6ye?=
 =?us-ascii?Q?bi7gcaKWHnCWCVlC6m+EP8yex73jCPGtqfqHocmMZH6IGStcWMOVuVKzoK8T?=
 =?us-ascii?Q?GC4zUpCh0SNLx5HqrtOLTsIIGdo3qfrm3nAEhej1LKmKs5YGF42GgwRL/Udb?=
 =?us-ascii?Q?ctMUWNeOMNjSHR0GVOLAVLWa7fQJ5DBxAZhDr2TA8LMEvAVVyZSK7RFYhrZo?=
 =?us-ascii?Q?24QnrPU/dV0nyfs3phO5flPapiT4aE3G/XilUkRXubBKNjDjaoPPYTP8zHd+?=
 =?us-ascii?Q?0f1tCgYiyIFfPAo5ngyPg5tbGBXQ7k2g7xBss+E6RnrKQ/fRYakkUDqmBy/Y?=
 =?us-ascii?Q?lhdbGrligjCWwUyXlPmFp4MZkYgujB75Qy+/JL9ecxSigB6sK+vVQxTOn43c?=
 =?us-ascii?Q?IKPJAfTUJvQojomeMwPn5WHbBc50gX10en/5RHlEpF1IAzeQ3/G7jaCkSDiC?=
 =?us-ascii?Q?IQZXbWBmjPYl7/RvVwjjBKx4f1A4jwZVcTy0ZS+iIZaSl5DBtFtYXU0TdZpM?=
 =?us-ascii?Q?rawBqvFkfJD9C1IstvxZUFpmczNRZDpex3VZzHMK/Zzu1ijseyPX4vdPJ+ch?=
 =?us-ascii?Q?wYXxys1s9W6hZbU++C6ZiVMGXCDePKuBbVrAg+bLrV4nIJiEomrG2VrczPHf?=
 =?us-ascii?Q?877uHho7IkqRXcqkr/6yB4eDOto=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50cd17a3-ab57-43f1-2cb7-08df5614e612
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:53:07.2843
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8P110MB2322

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
 libselinux/src/checkAccess.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index 3cdd2413..9894a193 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -1,9 +1,11 @@
 /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
 #include <unistd.h>
 #include <sys/types.h>
+#include <stdbool.h>
 #include <stdlib.h>
 #include <errno.h>
 #include "selinux_internal.h"
+#include "avc_internal.h"
 #include <selinux/avc.h>
 #include "avc_internal.h"
 
@@ -26,6 +28,7 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 	security_id_t tcon_id;
 	security_class_t sclass;
 	access_vector_t av;
+	bool allow_unknown;
 
 	__selinux_once(once, avc_init_once);
 
@@ -47,11 +50,13 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 
 	(void)selinux_status_updated();
 
+	allow_unknown = !selinux_status_deny_unknown() || !avc_enforcing;
+
 	sclass = string_to_security_class(class);
 	if (sclass == 0) {
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown class %s", class);
-		if (security_deny_unknown() == 0)
+		if (allow_unknown)
 			return 0;
 		errno = rc;
 		return -1;
@@ -62,7 +67,7 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 		rc = errno;
 		avc_log(SELINUX_ERROR, "Unknown permission %s for class %s",
 			perm, class);
-		if (security_deny_unknown() == 0)
+		if (allow_unknown)
 			return 0;
 		errno = rc;
 		return -1;
-- 
2.56.1.windows.2

