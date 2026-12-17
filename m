Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540487;
	b=jd4BD0NsfxBPV3JCFo8ciAf0y0doOUhz0c819TiT5e2dgj0BuF6RsrRdMXqeZUwgyRmz
	 3AeC4e7USXwOr7VLXO3xadnquBp6Jn6qxRTvolRjYtEDD0zTTLTxuf5CyuO/Y4VLCCsyi
	 9al21jPxfiGdjsX1K6XKjgHkTnvnicv8z3TP97otgYQZr5sYbEobIPsTEIomk2HIbLrpq
	 uX1efxeiqaBgKz7GkYWyUhH84WiXzQ8WPXqLbHzwnMr9+3aETBLoz2ZiTuwsMPe2n4jsc
	 hqsCLvhlNWzSPrs9e6892lMXiqHRMIN/9wa16Wk5Ts/TPiLEN2d8QE1dSWa4O0qH3qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540487;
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
	bh=J80DguZblM4Jenp9BlI7dU9LgblyC2lID16qs6kJEe4=;
	b=KwKaUqqFqoyllbaQj71J1x/Big77Ck8E//IOT0hArb1+8lHa0GgAJBIE/fDkn6BMKRek
	 Ee0XlzgeTOCooC7JQL4U9kyVbJBEY/92Zh95mHwba/DpDw0kqIyr1Qpm8aFPk9WTNhOvp
	 CFNlQu/krtsd7sw2rt5XXN+4MJtnqP+HGeVQyHstQMu0jM5nh6onsTln6mOGdELhsvhsy
	 nJGzgmLl1hf5900/TfVmQpwnjoZ1kog+vJMpHC+chVZNzhCAWNTdPhjrA0BeKc4mgE3lT
	 IFglSvalbJNScy4XDrTxqpaVvOpUgZbBgaZ39tdmlz0jyq6S0tCP5+FIh5jmolxGVbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=YE+2F5yj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.78
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0078.outbound.protection.office365.us [23.103.208.78])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15C2606A32E
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15C2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=YE+2F5yj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=fYRWrBJhXikiRPwn7kHJ540XKEvUCgPMZphnMgpCe/9vCCVAGjLg9xRYD3FCummDrHFVqqgdcksdSqd81Zr6ZxtXLEbU9iFU1E7sj22hj5WkXDBPvxsYAFSrzMZ0+fbF6Qe9uW5MMKiRHGVmAgiVpUmrZGe5gTmg2GqxnYxe8BXGRgkd77L/jVpum3EKEhG74DUu4UFWnLdEFyG+9fG5p4pXs5F6BHGx274exEud4lITMkLJBENmcbW3x8P3xBIB+b4KmSPadSM92bylynrrp+GMTgFrLib4h+UT7YoO5nCeyWMDY0JezlsJBXsN5LPJdGRd5NodieP5QLvkwm7DOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J80DguZblM4Jenp9BlI7dU9LgblyC2lID16qs6kJEe4=;
 b=mKLPlDgf0dhd0WV/bLCorKJZ7kNGQBh+3u4ggkXXF1jve2jbW/RnT756bJNqwHuLHuzFrn8CkFKld2pWzv22BY2QGl1c+NV/7JDdNl8mjaot0y1O9Y36OnWul4xcBWIqOJW4TRIbgDixWIDhX6c2zWdP1EQYMkJCVrW6DUSQ+vxCvBobmRpzEG5OaazAy9KmH0hgdR7nQuCxpKfgaLFPjB9JcId4sMKmQfglJbKcHi1WvoNcSv1hWjjDLXRCBXVAxlYvn5WjCrcJCYa3PlFsNfwPXF5nUNVpMugHj6Pipkd8TfWGMpcNzxqGStGRE+9ILu+BGvLTVXAWklzyLKn79Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J80DguZblM4Jenp9BlI7dU9LgblyC2lID16qs6kJEe4=;
 b=YE+2F5yj4ksQFOuF9z7InIMarHIVR5pQB7YKZA4wSmE3t2Eo7SbfccWZa8PGV0gKq0EpkVykLYFgtleoHbEgujOwUV+XwmfhdXSF0Rd0DaCdyQJ6txBBzv0BVwW2Y/HOAKjIvdutsuGiwnxbMu3y11ztFZORP7GePqx6tuTWY9RYAXdclPfIzMkg66jMzrNZFq2lCdzVQkM2aODetl7XtJzsssU5EB8FUO4bJwLeMlsT33ZuOm3tpIgH/PVD7br80eTwc4rPlgiO5IE4T3eygOxKmhA93t5FZ4+t4425jhhjXlG2gL9ZWs3qkXl9K/OIZ7PCy+BE41vEEMA/a9nHDg==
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
Subject: [PATCH userspace 2/5] mcstrans: Allow overwriting location of conf files
Date: Thu, 17 Dec 2026 15:47:50 -0500
Message-ID: <20261217204753.1413-2-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0016.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1ba::11) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 23032029-4b13-4648-e873-08df5c7f0831
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|1800799024|23010399003|366016|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|22082099003|18002099003|55112099003|261022075727099003|56012099006|261009223027099003|3023799007|10067099003|38350700014|6133799003;
X-Microsoft-Antispam-Message-Info:
	cl0hYZlk3hEuLT8oNQsHa4cQeDTe04oseNlW354RHaR/6v9W7MTFTLIHc5ls54BxtsJD4KK0wBJDIquoVvfNYv0q/LllWSR0qUjo2rUhHTs2L46e6CdWTvIlmnScX54FiZY0peg38wRwPSIzw32JXT3k2UtJUE70ivIrOWjF71pxZaNzpuXV21mMfb7uV/Six06dGb+36wk05vb3SJj+Fq2OyLpqAu+Fzicu2jRBJ+i3/K9/1ftWfvu2ZhYw9HwHUTFd6MIjzpyC9oYhu7yeBHbYKl0ITiHnHsdgHOwa5MCHJcpZhhkHS/U1M+7P0C7wv6wYriYM7FQtKuB3b41QW1P0GfzFgMaGYhcOBvUAXYpeuh+hjz5k05NXty8guw83oD1uFysub2KfvekGrctAVhLWk2FY4P3PBYrjX2258qhbtWmL8Bqm5qleJzgzdp3ahqDVTcn+e3waqlMHiVjoDHwTK86r8C6eHPWjvdhRrCoMz03vuiOu2yVt3D4Q3SztswQ0ju3ZW94C6cRuR+AMF81Z6iAJbSSTq/5jhySZIsovrSiytyWfL2o0mD8Tkz8ZMf71OaFI4IYeutaBIaGTeA5dJLQoCJq6Y+FagAIJnQY5DOdZtE55otbpRTStYIOS8TfIaHoSAHqKzyphNq+UOXNuVqpQVOdu4z8MUfBVuHLdkvAk8f/fvzkbnc/nSyRKBJC+yr5MJ0vjTtB6XX0xhg0ogsdOBEy7URMxDczSpAM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(1800799024)(23010399003)(366016)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(55112099003)(261022075727099003)(56012099006)(261009223027099003)(3023799007)(10067099003)(38350700014)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P+rJJz2IJE7O0lz2S+vkCx4WUFIhilfjkSndfp4pBIaVJNPYN8OgaTjRLH85?=
 =?us-ascii?Q?b8ysRtdNnYdvZhADYoV7NK3ZRKSdzVHg8v17/weZlYLORbiu3wiOWVgd6kt6?=
 =?us-ascii?Q?sNgTK5p6F+St4MJ4wxI9X8rHYPGlgRfBBOQm5ozqX5JzLdbWroOK1PUMKHB9?=
 =?us-ascii?Q?v+uF6nSfA7kKuWDm+uH1vBkZGUATQh16qTlPDBPaYOC+6SXc4wnNIKun0ZLx?=
 =?us-ascii?Q?7J5pxb0QSrIecLpbV5ChjpAeS5OhyCtE4FiuVegXY0NCd68hOpHLnNPEVXYL?=
 =?us-ascii?Q?1bRNTv7ysnfZHyw+REg2dHCvxlhZT0Tn9TxbxULpC+H0OlNntRZBkfqEAD9K?=
 =?us-ascii?Q?YYigkLSO1SXNw8JT8u6p9Tkq+DqRfiK/fP6d+r8myTd3+R8gOaoDpsTApu/4?=
 =?us-ascii?Q?t/MY198vbVjVw3eLngpQl4NDLSCGleiDGhMoReDLY9moH+aoB374sUtNiUMx?=
 =?us-ascii?Q?b/L9UVGeVye+NReo2zJP9xD1YAUIayFig18qkhKnatkXKkibD27O5ng8gi8A?=
 =?us-ascii?Q?G0QPte6CnVuI0VI2jPOYoM9jE2T/3qCOiDPeSTqeMBw2e8cmrAs1NhZawlMJ?=
 =?us-ascii?Q?CtjN38p4BrWJE1Zi05Ts/yYSi9yQu3IanLuGr6F9r8WI+MY13vp0SdqYweMn?=
 =?us-ascii?Q?5sGWEMDCQUigsF3h3yKhPFcWm6geCNAW67A7hWP6RN/5ienS/1a834islBhF?=
 =?us-ascii?Q?5VXWOqEF7YOwv7OIM4EDsMDmvl2alj68chVaKGhY7mucK4sFerFuYBNr7cUF?=
 =?us-ascii?Q?rSRRYF8PTySBaA21Qq5FKM2nqmGiFYHwenwBBqbTTfCtSpmvUcD2OFS5I0sA?=
 =?us-ascii?Q?20T0y9oaeisFS3mqW0aWHwWhNrN3RtowVNq7pdZk90F5OefOSY1QA/vdaegq?=
 =?us-ascii?Q?VVudtFbzYHJbhRs/iKuVA0/sjFx8/IXDKQCP0PfbtWGGi4N4304/0ZRRzBKj?=
 =?us-ascii?Q?KFIYzM6nbUC602K4dJY6gh0iONF1RdG3Puz2pBoNL2MEVb0Cmv4UVxhpe8WJ?=
 =?us-ascii?Q?ZNKRHfR4Hs+scz6tmTa2esO7OqeoOjXeXM0jj+IogHgIm3XaAbYz62zUmYBh?=
 =?us-ascii?Q?akh1jBiTR/C8JlKiav0vuC09XXXKj5muCUfAHi+4kb61lBwmtV0EcCBkVrjL?=
 =?us-ascii?Q?cabkPnnT55lH+m1KB+20cIC/cU0viHIPbEMUQuaWNFv6znSQ4re/Z8e6CPJo?=
 =?us-ascii?Q?sapO4z4HCgPc2lRRLp5nzfXEd8j2Bk3U4FKb+Keg3mbmMLctMyMhhnYNH04L?=
 =?us-ascii?Q?0ATwWktvP3c7//ik8sgpR6goxh1T1Tw600s39U4grJKcHgSxW6l+waCotofx?=
 =?us-ascii?Q?jkQvVZEExmXA0IhB2TFAv9/lrk7iS6Ea19ANXidHMyf4Na1clS89HmG0E6v/?=
 =?us-ascii?Q?8U/QTZUTj6gMYznxIqKnWVO0x6+mpJcvyfnc5DyxmecTKoufK+m5CiTwN353?=
 =?us-ascii?Q?Z8d3P062DhXDCnOn1I8lPUTz1fv7o1DYhuD10cCV3uYUtsktAHXaLe7xXYY4?=
 =?us-ascii?Q?0zRc5oPWp6Lm6ppM0z2jKnQsw59WyfAAPKuLGWAcASd+EBw1jglG/0Cfjaoz?=
 =?us-ascii?Q?j1PFrMtVgivWo81lH3Yg0C6tc9SaDcCL+2H1lPX/6kRuF6bjGxfDawV2D3M9?=
 =?us-ascii?Q?DJHKb3n+2OZMovjqPQERqzanz622NUIhWjumcc+PhVDZK3IOuxyZfQaGDrhu?=
 =?us-ascii?Q?vEPzTi4oBm+fZDOQhjkcmfof0II=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23032029-4b13-4648-e873-08df5c7f0831
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:57.9618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB1658

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Adds command line parameters --setrans and --secolor which overwrites the
location of setrans.conf and secolor.conf.

We convert the paths to absolute paths to avoid issues handling SIGHUP
after our call to daemon() changes our working directory. Currently,
this function is used only in mcstransd.c. However, it is implemented in
a new file_utils module as it will be reused in later commits.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/man/man8/mcstransd.8 |  6 +++++
 mcstrans/src/Makefile         |  2 +-
 mcstrans/src/file_utils.c     | 49 +++++++++++++++++++++++++++++++++++
 mcstrans/src/file_utils.h     | 13 ++++++++++
 mcstrans/src/mcscolor.c       |  8 ++++--
 mcstrans/src/mcscolor.h       |  2 +-
 mcstrans/src/mcstrans.c       | 11 +++++---
 mcstrans/src/mcstrans.h       |  2 +-
 mcstrans/src/mcstransd.c      | 42 +++++++++++++++++++++++++-----
 mcstrans/utils/transcon.c     |  2 +-
 mcstrans/utils/untranscon.c   |  2 +-
 11 files changed, 122 insertions(+), 17 deletions(-)
 create mode 100644 mcstrans/src/file_utils.c
 create mode 100644 mcstrans/src/file_utils.h

diff --git a/mcstrans/man/man8/mcstransd.8 b/mcstrans/man/man8/mcstransd.8
index 8d255a6e..06656b48 100644
--- a/mcstrans/man/man8/mcstransd.8
+++ b/mcstrans/man/man8/mcstransd.8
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
index e9f3b612..8506758a 100644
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
@@ -979,14 +979,17 @@ end:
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

