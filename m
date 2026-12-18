Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614409;
	b=DSbOQRzV0jZ6n6BLh8Kslc0naW/sful81G5OLPokeM8dvyKdUlZBMCdqJ/Jd1xBh/cIh
	 NNQXzlKp3CxSkAlnlZFmR/AxiRXYwXuums54PFXdRxBXJOqHnRJwVoi7ByeYl6Aj3DWjM
	 xm9R2o92MAwugVkC9uYa5AAChVIwZnCmcHjzHX7v8KIQAsNT1g+t3atRoSq4VI8sDA74i
	 XFjjqjy7UWVNR8LZOVhkG2qn2miUv3ArckFPEbKM8TwzHuRh/X7qyu14kSnpTTppbAabX
	 +msdiFVdLHWju44NrD2V+/1m+T7A+/aYS4pyEFMXrONpJ659/wPx1QaWMVMKGPK5I3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614409;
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
	bh=P9m0NaF75B/pwpeTSWxGgmWaXZMeIFGzJI5DhBi/u98=;
	b=PDmRsMzBlqBhC0GqySx6Xrop1DQHwMAeCYCdho/4dvHOE27D+P55/KIAB+umHYfDHRNy
	 fkjpHMhCLMSGly4/HVDyRWkvyC8WbfbcEpHaE94r8zKw8CgZGSUD4HIfMhETmAAz/x2Kn
	 8DWIWoFJz+lr2RD4WCieuDl28ZzbQHe9PUJ64Rs/do4UXokuK+R2Hi1N0ab7TQcG5Zvkg
	 WgpQ4ThGcgkBzUHu274aw+NBj82YJL6qQrvAXEXvKV2HBUNTENj30gqSbpSJIkrdkWDgm
	 SlbIZ5pEE9+S+WZDQexFzByZg5Aus+1Gfrjo8NZRibZ9nwNiNTSi8dUHeW1254zdHnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=AxSG5dKk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.50
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0050.outbound.protection.office365.us [23.103.208.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E37606A32F
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=AxSG5dKk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=nhPoSjV+D0y0mHXzOZ07VIwH6wGBj8WYpXK0fYPDua8WalENhx5hzwn2/uDBJSfjbcta1ChBVtMXUBnCyxFvwk1D0JdxIvXl2Q1xG4MUonjO6Xtxc07OD0mHeRTuAH0vokI/2cuEHIEa9UUWum2vruKnaSCc4/plI3AGSzqiPBivVmAMvSfmj6mKjTHnu87ac0gQkzMT09/OVbNN5OPCecNcnTy79zH1B8W+ZZ683sUBtdcbCxxJV2lPlZZMKF96Pli+0SF4BgotAPKm809ECLfKTiyIKjoTx+gFk6QbKmxE8L8jQkPw3nklhBSOgeZKdnltEYKwS5mIm5GSp5VbzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9m0NaF75B/pwpeTSWxGgmWaXZMeIFGzJI5DhBi/u98=;
 b=TCCHTwy+3ftFYLTv9UA4PfOfph+zZnePCzBZYpLaRlPZoUc3qgsDRCqyf1/D5UMwp2ksG9oNVhxQZCQDXgMgCehYwTTOQjO5qW1bJEL4tPqQXC6LmId7NJsE50RQtZ+JBs1XRtcSOdK9kt8Ogie7c39DbUXXcRuCMmPvLCCZUaLs193MgdQ2PPZs7AtpNlWT0Hg4k2bFyLvygL+vs1UQ1N6/8PS+QDqEwd+QrfBoFRMSmKfYNDa4ksWC0Mduw9kWCVq+Z+uLmsiqXqrR+9CzKBrNr+FoErmesxwugeq7BFLe0SkZ+fZdG9koGi5rQ8M+vKDs/r/wZwfiQElPNlU+/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9m0NaF75B/pwpeTSWxGgmWaXZMeIFGzJI5DhBi/u98=;
 b=AxSG5dKkPMYh3uaqijiKpaJSFu/My7XVv5ONcg6S3pQUI4MD6jOIci8kX92zpLduW0bOLBJUiiwHpcNKU2+wvSJcZXfTmYPT5Bc6yXpZ2M/6mGMAS6He61Ra2E7Lx2M+e14N4iE6vZis893Zt/173fNGoET0yRbZ7/4vl3RFZbqClHcEMLI6fAWh3nuL6vGsqsGGlEDoA7HrpcZZJnvzpE9nHPglxcZLtKODFlUICpM91ibZthJLxwzgdehl0qHzd3dz6Kov2umWH4zXWMi7SJMMl3lJLKVJoasv/01HKuv7w09wTh7LAuclOrIq4O3AcAIDIr/y+yk5zrFALEj6oQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BNAP110MB2079.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1a1::8) with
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
Subject: [PATCH v4 userspace 2/5] mcstrans: Allow overwriting location of conf files
Date: Fri, 18 Dec 2026 12:19:41 -0500
Message-ID: <20261218171945.1611-2-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0044.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1bb::29) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 1043e4bc-641a-4a34-4ede-08df5d2b2517
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|56012099006|6133799003|261009223027099003|3023799007|38350700014|55112099003|22082099003|18002099003|261022105027099003|261022075727099003|261102130727099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DEZrFDB6KDgrKVI1G9OyiTeL0YwWPTX194pWqcMiNHN3k17+wUxmiBeMJ1gyl2DXDfsY4m/0dcBJC/fnPFS4El8ZVPTsgqMTtLckdG4nL+kFDJ//lStfVXW8pg4paE1ind3k4U4l9kcPc6I3JMrTfbR1NAQmmu9Mw03rkO6DcPKMk5F217mwTmDJProeChj5sP4V85xN/Dey/Dc44Ofbj63wNRb9NKzScRAAWWq2rkaIE+7WE7Wa35rRSAQLB6N7Ltt2r5Ypsa5bsoJ1aRRog8Iqi85PwX7yGaD0K24CDHBngUwm8s+s/dWk5YyUylsu9bm12/+SOaV0iqwwf/nTKucu46ZS6Zs3m8mTuUHlMDJthkGdFK5YDr11ZCtln+tgF9dpINGR8WGu70FiiTnd19xjNFpW9tiV84h7yc8QbZtW7CepD1kEi9v7DRNFwt5JTcwma+5f0YM0zYx2e/zEJAnQMgbYKS+/GhvLVISCR2B1EZXNVqXCV/ep08XvxTAo4xmhOt7YZI/tPSasnxHhIK/SQBWyylaYsxEyHT86VVu7ykwGVGeyAwCo/0rJ696mJZ5sgK6rVDSXJTAqSa0MqZOvpxB+KwGMbkLsnCNySLIBGYQLrVZxyLy7CE0hfIVC8JuLyFb9r6XqRNopUOToxSwjdaoACbwyx53pMIk2KQkyi9+i8Z1mM1xPd8keFZyqrzqtyDhFUQiYWeluyU40TF9rfFLgvIkgg7B0TypSLSU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(56012099006)(6133799003)(261009223027099003)(3023799007)(38350700014)(55112099003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102130727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j5j7fTB2S0xMJInqHqRNEwA18bCUp5f6ggzolpdsVSqE0R/pGTBvvolJCGnM?=
 =?us-ascii?Q?VB/eFqQozgYXFUHziofzXuVGLg8MjSs1oqs2zzix38Ze9tikdww0ngfDQda0?=
 =?us-ascii?Q?kjJQHJCgvyE8w0yI+5HKSQcHDiYH9Ad15PjrVXatsKtdG54FJGSJd6P9GXQ/?=
 =?us-ascii?Q?PRcsWfpPSrT+1h65SsOcYgsvTyPEQAx7WFpVzIxcmoJMOQU65AFzNMiiWJ/D?=
 =?us-ascii?Q?RipdrPCeEP3d5VehH1OqeT8hcoVrtbgcG7HNDAcAGz3PUQ46I9luawi5YHnC?=
 =?us-ascii?Q?ksFIObYVOQ6wvZXLAVlrrImCBaB9AOu3JasneXl68ac6ALWxzklx+0GcRp89?=
 =?us-ascii?Q?3vK2gYaqxC9PFWbkkNhC2uReyjlBy7v2M1lJ+AjJSEk4ZIqMwQU9Ol05TEy0?=
 =?us-ascii?Q?r2p/LfU8+KjPHsGdhx9+VGywo4mrcPVepSzfttDftRBVWRq44uBLFJ1doh+R?=
 =?us-ascii?Q?9NGmqzJvKAzi94oe/AAPblaBXwkUytOlZl+y90hW5NHViEmBKk7agBLJZK6O?=
 =?us-ascii?Q?Dkv25ma2utS1kDwAeDH6t08MmfcKglPfhqBI7SLOvVSh2xS28KS76uLqNKtP?=
 =?us-ascii?Q?krqcEqXFI7xwrxNcWE/4Pqx4ipyTNMrPvlRBigmRtrgr/KGfetdd34NaSiBG?=
 =?us-ascii?Q?BsiHkTgcK8WyF1lRjkDTBrMlUIpXf39BNFmpwXbz37kWheVtmrCqv0pxME70?=
 =?us-ascii?Q?OwbO1wBQ1VxyVMe1F2oqw/QukjD4P7UYj74xxmhJ8EGXKjJRCBPoYhrnW3wN?=
 =?us-ascii?Q?jrPGZYGnw7m32VC6WfAFO16EGAWJ96IEbqCHZY2AHDDtSWM7U/FiFyTRM+jd?=
 =?us-ascii?Q?QLgiyFv2nPyh+oiNAb1p1wFkp/QXfsxHW3/GUdgW7CjC+stCRtT34T4ZUnUs?=
 =?us-ascii?Q?7N+vBzTrvr1S6V6dMPTGCD4cj2YihPE115CiD94k+K2zPkCxcWsz7E8MpZxP?=
 =?us-ascii?Q?PVlSrLfnTpAxLPVj6y0gEpy+6iUqEiXjWaa01mqjfNDZ/v74odQBFegdFTyV?=
 =?us-ascii?Q?NvgLNWWcPbSzc5fJN814g0IkJRwltrTjwICP6VFiy5i55GyerSUPSDRkTOCn?=
 =?us-ascii?Q?FYwAEoKODhr8gAcCPikjr7aRfIE8DBniY/PNCHwz9wouQ62b0DGbU4bO8YAp?=
 =?us-ascii?Q?GY5zdfFAO9LBIK3zLNvtYK/7kMb+56kmphrH9Hjdr4qcb3xDm+zLknScrYRh?=
 =?us-ascii?Q?Sl0M0IxG+IRWWyTB/Kzn9gSbWFd7z3njLppZiYy0A7yYpGYyT3C90J/YmIMW?=
 =?us-ascii?Q?6IPPUS8lIhmLo2AGmaul+BGsPM26KnhUEYw1QkykeBu8/Z4GABhGsws2RvW9?=
 =?us-ascii?Q?+jf+hj/iNWE3KfyIh14W7jE0NwjQMsM42E6TV7wgwL4Vv6wpQ+CI0vOUN3Z8?=
 =?us-ascii?Q?wnCxFHJMiNBJuNizp3Qb7jIxhY5B3CKcgPZeXguB3BB9zN9iNPX1AiDlvApL?=
 =?us-ascii?Q?6YjHJ5sm3GhkYjicz+ZHjyQZ5mn9rctC1JbTLYA5iNPpDgSYHQ9cJ6IgQpne?=
 =?us-ascii?Q?pQ9Jpz/vnyZSxL3c2j75X+SDVvcqbGgszU4feLxsbP9mBYb0wuHWLMWr2LsK?=
 =?us-ascii?Q?rTKdZtzZhCK/tp/E32PHKNIInMPQjPAS4DdZ7HknR2J3H5Z6d2+9whpXxLIG?=
 =?us-ascii?Q?abyqJ5uO/gQPay8tiNickl0RYTKShv6wlfODLv2F0l9Z0ojArvp27o0GXmgC?=
 =?us-ascii?Q?rnWT40oB5qQs4RXLk28hZSU4rhY=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1043e4bc-641a-4a34-4ede-08df5d2b2517
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:19:59.7969
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNAP110MB2079

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Adds command line parameters --setrans and --secolor which overwrites the
location of setrans.conf and secolor.conf.

We convert the paths to absolute paths to avoid issues handling SIGHUP
after our call to daemon() changes our working directory. Currently,
this function is used only in mcstransd.c. However, it is implemented in
a new file_utils module as it will be reused in later commits.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
Changes since v3:
- Update synopsis in mcstransd manpage
- Fix testcase to still compile

 mcstrans/man/man8/mcstransd.8           |  8 +++-
 mcstrans/src/Makefile                   |  2 +-
 mcstrans/src/file_utils.c               | 49 +++++++++++++++++++++++++
 mcstrans/src/file_utils.h               | 13 +++++++
 mcstrans/src/mcscolor.c                 |  8 +++-
 mcstrans/src/mcscolor.h                 |  2 +-
 mcstrans/src/mcstrans.c                 | 11 ++++--
 mcstrans/src/mcstrans.h                 |  2 +-
 mcstrans/src/mcstransd.c                | 42 ++++++++++++++++++---
 mcstrans/tests/test_color_range_error.c |  2 +-
 mcstrans/utils/transcon.c               |  2 +-
 mcstrans/utils/untranscon.c             |  2 +-
 12 files changed, 124 insertions(+), 19 deletions(-)
 create mode 100644 mcstrans/src/file_utils.c
 create mode 100644 mcstrans/src/file_utils.h

diff --git a/mcstrans/man/man8/mcstransd.8 b/mcstrans/man/man8/mcstransd.8
index 8d255a6e..10199e7c 100644
--- a/mcstrans/man/man8/mcstransd.8
+++ b/mcstrans/man/man8/mcstransd.8
@@ -3,7 +3,7 @@
 mcstransd \- MCS (Multiple Category System) daemon.  Translates SELinux MCS/MLS labels to human readable form.
 
 .SH "SYNOPSIS"
-.B mcstransd [-f] [-h]
+.B mcstransd [-f] [-h] [-T|--setrans=setrans.conf] [-C|--secolor=secolor.conf]
 .P
 
 .SH "DESCRIPTION"
@@ -22,6 +22,12 @@ Run mcstransd in the foreground.  Do not run as a daemon.
 .TP
 \-h
 Output a short summary of available command line options\&.
+.TP
+\-T|\--setrans=/path/to/setrans.conf
+Load the specified file as the setrans configuration file.
+.TP
+\-C|\--secolor=/path/to/secolor.conf
+Load the specified file as the secolor configuration file.
 
 .SH "AUTHOR"
 This man page was written by Dan Walsh <dwalsh@redhat.com>.
diff --git a/mcstrans/src/Makefile b/mcstrans/src/Makefile
index 609b2d45..003bcdf6 100644
--- a/mcstrans/src/Makefile
+++ b/mcstrans/src/Makefile
@@ -11,7 +11,7 @@ ifeq ($(LIBSEPOLA),)
         LDLIBS_LIBSEPOLA := -l:libsepol.a
 endif
 
-PROG_SRC=mcstrans.c  mcscolor.c  mcstransd.c  mls_level.c
+PROG_SRC=mcstrans.c  mcscolor.c  mcstransd.c  mls_level.c  file_utils.c
 PROG_OBJS= $(patsubst %.c,%.o,$(PROG_SRC))
 PROG=mcstransd
 INITSCRIPT=mcstrans
diff --git a/mcstrans/src/file_utils.c b/mcstrans/src/file_utils.c
new file mode 100644
index 00000000..2f56632a
--- /dev/null
+++ b/mcstrans/src/file_utils.c
@@ -0,0 +1,49 @@
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "file_utils.h"
+
+char *anchor_path(const char *base_dir, const char *path)
+{
+	char *result = NULL;
+	char *base;
+	size_t len;
+
+	if (!path) {
+		return NULL;
+	}
+
+	if (path[0] == '/') {
+		result = strdup(path);
+		return result;
+	}
+
+	if (base_dir) {
+		base = strdup(base_dir);
+	} else {
+		base = getcwd(NULL, 0);
+	}
+
+	if (!base) {
+		return NULL;
+	}
+
+	len = strlen(base) + strlen(path) + 2;
+	result = malloc(len);
+	if (!result) {
+		free(base);
+		return NULL;
+	}
+
+	if (snprintf(result, len, "%s/%s", base, path) < 0) {
+		free(result);
+		free(base);
+		return NULL;
+	}
+
+	free(base);
+	return result;
+}
diff --git a/mcstrans/src/file_utils.h b/mcstrans/src/file_utils.h
new file mode 100644
index 00000000..81520d4e
--- /dev/null
+++ b/mcstrans/src/file_utils.h
@@ -0,0 +1,13 @@
+#ifndef _FILE_UTILS_H_
+#define _FILE_UTILS_H_
+
+/*
+ * Return a newly allocated absolute version of path, or NULL with errno set
+ * on failure. A relative path is anchored to base_dir, or to the current
+ * working directory if base_dir is NULL.
+ * Symlinks and ".." components are deliberately not resolved or normalized.
+ * The caller must free() the result.
+ */
+char *anchor_path(const char *base_dir, const char *path);
+
+#endif /* _FILE_UTILS_H_ */
diff --git a/mcstrans/src/mcscolor.c b/mcstrans/src/mcscolor.c
index 00fcafe2..6181c954 100644
--- a/mcstrans/src/mcscolor.c
+++ b/mcstrans/src/mcscolor.c
@@ -274,17 +274,21 @@ static int process_color(char *buffer, int line)
 
 /* Read in color file.
  */
-int init_colors(void)
+int init_colors(const char *color_path)
 {
 	FILE *cfg = NULL;
 	size_t size = 0;
 	char *buffer = NULL;
 	int line = 0;
 
+	if (color_path == NULL) {
+		color_path = selinux_colors_path();
+	}
+
 	if (getcon(&my_context) < 0)
 		return 1;
 
-	int fd = selinux_policy_open(selinux_colors_path(), O_RDONLY);
+	int fd = selinux_policy_open(color_path, O_RDONLY);
 	if (fd < 0)
 		return 1;
 	cfg = fdopen(fd, "r");
diff --git a/mcstrans/src/mcscolor.h b/mcstrans/src/mcscolor.h
index c37fe6ed..53ade239 100644
--- a/mcstrans/src/mcscolor.h
+++ b/mcstrans/src/mcscolor.h
@@ -2,7 +2,7 @@
 #define __mcscolor_h__
 
 extern void finish_context_colors(void);
-extern int init_colors(void);
+extern int init_colors(const char *color_path);
 extern int raw_color(const char *raw, char **color_str);
 
 #endif
diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 0364f819..7891c0c8 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -5,7 +5,7 @@
 /*
  Exported Interface
 
- int init_translations(void);
+ int init_translations(const char *);
  void finish_context_translations(void);
  int trans_context(const char *, char **);
  int untrans_context(const char *, char **);
@@ -985,14 +985,17 @@ end:
 	return rval;
 }
 
-int init_translations(void)
+int init_translations(const char *translation_file)
 {
 	if (is_selinux_mls_enabled() <= 0)
 		return -1;
 
-	process_trans_state state = { 0 };
+	if (translation_file == NULL) {
+		translation_file = selinux_translations_path();
+	}
 
-	if (read_translations(selinux_translations_path(), &state))
+	process_trans_state state = { 0 };
+	if (read_translations(translation_file, &state))
 		return -1;
 
 	return 0;
diff --git a/mcstrans/src/mcstrans.h b/mcstrans/src/mcstrans.h
index 0addb325..eb603388 100644
--- a/mcstrans/src/mcstrans.h
+++ b/mcstrans/src/mcstrans.h
@@ -2,7 +2,7 @@
 
 #include <selinux/selinux.h>
 
-extern int init_translations(void);
+extern int init_translations(const char *);
 extern void finish_context_translations(void);
 extern int trans_context(const char *, char **);
 extern int untrans_context(const char *, char **);
diff --git a/mcstrans/src/mcstransd.c b/mcstrans/src/mcstransd.c
index 3db58a17..b30e2627 100644
--- a/mcstrans/src/mcstransd.c
+++ b/mcstrans/src/mcstransd.c
@@ -1,5 +1,6 @@
 /* Copyright (c) 2006 Trusted Computer Solutions, Inc. */
 #include <errno.h>
+#include <getopt.h>
 #include <poll.h>
 #include <signal.h>
 #include <stdbool.h>
@@ -19,6 +20,7 @@
 #include <sys/uio.h>
 #include <sys/un.h>
 
+#include "file_utils.h"
 #include "mcscolor.h"
 #include "mcstrans.h"
 
@@ -60,6 +62,17 @@ static int sockfd = -1; /* socket we are listening on */
 static volatile sig_atomic_t restart_daemon = false;
 static volatile sig_atomic_t terminate = false;
 static void cleanup_exit(int ret) __attribute__((noreturn));
+
+static const char *SHORTOPTS = "hfT:C:";
+static struct option LONGOPTS[] = { { "help", no_argument, NULL, 'h' },
+				    { "foreground", no_argument, NULL, 'f' },
+				    { "setrans", required_argument, NULL, 'T' },
+				    { "secolor", required_argument, NULL, 'C' },
+				    { 0, 0, 0, 0 } };
+
+static const char *setrans_conf = NULL;
+static const char *secolor_conf = NULL;
+
 static void cleanup_exit(int ret)
 {
 	finish_context_colors();
@@ -416,12 +429,12 @@ static void process_connections(void)
 			syslog(LOG_NOTICE, "Reload Translations");
 			finish_context_colors();
 			finish_context_translations();
-			if (init_translations()) {
+			if (init_translations(setrans_conf)) {
 				syslog(LOG_ERR,
 				       "Failed to initialize label translations");
 				cleanup_exit(1);
 			}
-			if (init_colors()) {
+			if (init_colors(secolor_conf)) {
 				syslog(LOG_ERR,
 				       "Failed to initialize color translations");
 				syslog(LOG_ERR,
@@ -463,11 +476,11 @@ static void initialize(void)
 	struct sockaddr_un addr;
 	struct rlimit rl;
 
-	if (init_translations()) {
+	if (init_translations(setrans_conf)) {
 		syslog(LOG_ERR, "Failed to initialize label translations");
 		cleanup_exit(1);
 	}
-	if (init_colors()) {
+	if (init_colors(secolor_conf)) {
 		syslog(LOG_ERR, "Failed to initialize color translations");
 		syslog(LOG_ERR, "No color information will be available");
 	}
@@ -549,14 +562,17 @@ static void dropprivs(void)
 
 static void usage(char *program)
 {
-	printf("%s [-f] [-h] \n", program);
+	printf("%s [-f] [-h] [-T|--setrans=/path/to/setrans.conf] [-C|--secolor=/path/to/secolor.conf]\n",
+	       program);
 }
 
 int main(int argc, char *argv[])
 {
+	setrans_conf = selinux_translations_path();
+	secolor_conf = selinux_colors_path();
 	int opt;
 	bool do_fork = true;
-	while ((opt = getopt(argc, argv, "hf")) > 0) {
+	while ((opt = getopt_long(argc, argv, SHORTOPTS, LONGOPTS, NULL)) > 0) {
 		switch (opt) {
 		case 'f':
 			do_fork = false;
@@ -565,6 +581,20 @@ int main(int argc, char *argv[])
 			usage(argv[0]);
 			exit(0);
 			break;
+		case 'T':
+			setrans_conf = anchor_path(NULL, optarg);
+			if (!setrans_conf) {
+				perror("main: Error resolving setrans.conf path");
+				exit(-1);
+			}
+			break;
+		case 'C':
+			secolor_conf = anchor_path(NULL, optarg);
+			if (!secolor_conf) {
+				perror("main: Error resolving secolor.conf path");
+				exit(-1);
+			}
+			break;
 		case '?':
 			usage(argv[0]);
 			exit(-1);
diff --git a/mcstrans/tests/test_color_range_error.c b/mcstrans/tests/test_color_range_error.c
index 9362e46f..b229bac9 100644
--- a/mcstrans/tests/test_color_range_error.c
+++ b/mcstrans/tests/test_color_range_error.c
@@ -166,7 +166,7 @@ int main(void)
 	char *too_long = even_categories("s5:", 1022);
 
 	write_colors(long_range);
-	assert(init_colors() == 0);
+	assert(init_colors(NULL) == 0);
 
 	/* The s99 rule is skipped and the first rule that matches is used. */
 	check_color(fits, RED);
diff --git a/mcstrans/utils/transcon.c b/mcstrans/utils/transcon.c
index c5f9211d..0b98a95c 100644
--- a/mcstrans/utils/transcon.c
+++ b/mcstrans/utils/transcon.c
@@ -18,7 +18,7 @@ int main(int argc, char **argv)
 	char *scon;
 	if (argc != 2)
 		usage(argv[0]);
-	if (init_translations() == 0) {
+	if (init_translations(NULL) == 0) {
 		if (trans_context(argv[1], &scon) == 0) {
 			printf("%s\n", scon);
 			freecon(scon);
diff --git a/mcstrans/utils/untranscon.c b/mcstrans/utils/untranscon.c
index 167a94c1..7b577999 100644
--- a/mcstrans/utils/untranscon.c
+++ b/mcstrans/utils/untranscon.c
@@ -17,7 +17,7 @@ int main(int argc, char **argv)
 	char *scon;
 	if (argc != 2)
 		usage(argv[0]);
-	if (init_translations() == 0) {
+	if (init_translations(NULL) == 0) {
 		if (untrans_context(argv[1], &scon) == 0) {
 			printf("%s\n", scon);
 			freecon(scon);
-- 
2.56.1.windows.2

