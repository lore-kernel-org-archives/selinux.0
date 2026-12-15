Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368022;
	b=jOaF7kcnKCZ4YsStiN7LAEElC6lwaRTVgOTekBri6+9d4ZjtCBKMPHVBe/6uoiCr/zLL
	 AloTLRpsngSM3tnML6qq4bApUVw+whxLH3X50ql5xnlQNgtnNaGH8DKPGtsdOHvj0HqnT
	 c48O4wKSNk5EFMwnIh+IN0dWqFBNi9knj7cem+y00x77MeqffKRSNZkGbHSFjU2FemTlQ
	 A0v3KMBEZIzYokeVlOjQdJMp/oErW+1UEvhgx4qU790Vt7SlBQ4/cCSjX9UHJ6EatQP+4
	 Ss6xzHO7de3ikibznDJhOkrLfiNs91rNZVcaXJAXLZz4LrEKqyyEWNo4IdrUW62r5QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368022;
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
	bh=xA16XGbBgUtTVi4H25OlUlBvw0QL0NZhE39BNtJvaCs=;
	b=HzrhLQ+hM0IT+FdhL8IGS9FQMgZYv8LvJC1Ujn0iCwYlFAwkH7Zv3095yZkOtnT8ExHv
	 DOO4cX6NiCY6mrf7ka54iBleE5PFgg7FIBcyp8U/gNMm+QIFEz+r5LPDlDa6zk6+UygSa
	 TeoBDmGr1nql8YPCdi9qsJ1XjCZ3JC23xUoCJjOJ/ZBMmmZ10cr+4LDXwtZ8ejh0C1x1z
	 MjamnPvl79Yrnqe2sYnbgASwe1nN0rptGMUtII3+cfTJU2DNkC+iu2MioeUb4POyQjI4A
	 ksV4CfZzMIdwazQoeRzZm6NIXHGrLq4LfuxyLiZ3oY+mAb6b9Ae++5svx2P36uxMXUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=FDr21aQf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0079.outbound.protection.office365.us [23.103.208.79])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3DB606A33E
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F3DB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=FDr21aQf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=zZWOsD/Vss5KjnYUykIgQSXVLXR6ScykOD/cdDMuEiOrnOuj5noWB5clNWAFdcB3GxrsO9asihOKP4eaxOqEunQ0RRn1rVV7DUGlWBKvbTqcsWjsnhJf0IR2m5+FU9fIDg74Uq9KafMEgqop/VbmW04RysTxKfKwa7+cufR3QZ7/FcDGP5f5QSNhRYfAmW8MN6FD4tbR4NsZox3CthZ6NLCPWJrrRRIMoLI/u3YVOVNWv/MFODwzbNE8BPaF7g33FEkd3x7XDoNfuEpDbmiNoQPjm29B0pqV7EXaOgtBOB2gniG1FfA9AJ8wdaa3RbTJyh6ZcYTvQ2bbUConi6ojkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xA16XGbBgUtTVi4H25OlUlBvw0QL0NZhE39BNtJvaCs=;
 b=JAuVmOliP7nOBVEu7fYTSVdZTlpzTwZ5oQehv2jRLIKbrXGxhvJM18EvYN2qJu/dZ+eN0IpEtMWpN2TBT1H3cLvzZ+R8FRBN1tkbqW8lVJUlt8zTL9vgc2eVxeonPDPoC+Fecy0apyI3PmUVsBeVBWyslbsA8BdH+FO6jtd1LFpijdYIOSDDTV36VgSCaRqZ3nidvvUtqnkbSddjh/B8W6k3Oc4GrTAkm+GPJWe3+Tz/hFYbV+A0otjcOuctSoUxooRME8maqXO1Yaw/A6JFNGEz6Vm4typ5sRHGdApOyubsXwHUSHPfDNG61YZCjFsdGu23xapFOhasBiAIy5jDXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xA16XGbBgUtTVi4H25OlUlBvw0QL0NZhE39BNtJvaCs=;
 b=FDr21aQf39/ww/XLmirJn0sUcezDRXhkzHQ6nIojSk39LKIfNoB1Vyyw3pF9y4HXcGplYydjVMak0GnX5w11BjGjHn2LN1723Za9zZs9ZBgNr9WTaFQEGxLHV32SftRoAzq7aaVJF/PhTfwVycboRP84rgM6bhBBYgH/ndgSaFJJrdfnyNY0cNBcKKDsZb4TWv7BIe5u/CKoGS2fxVOodStipHa2d2AfE7Wc5Xto7NqZNo/3SUmAOxssr//EM8arm9EGEm7JJF+P616aQNQ21JhDrlbqRs+dnJMZySUeo3mfvhtHvWN6T3+CcOBWmZrtY4mGcvljVDPTXcSCMqlr4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by BNYP110MB3075.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1f7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 20:53:25 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%6]) with mapi id 15.21.0662.017; Tue, 15 Dec 2026
 20:53:25 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH v2 userspace 2/5] mcstrans: Allow overwriting location of conf files
Date: Tue, 15 Dec 2026 15:53:14 -0500
Message-ID: <20261215205317.462-2-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1P110CA0024.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:14f::31) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 8de0dd90-e772-4565-24a8-08df5aed7644
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|366016|1800799024|56012099006|261009223027099003|6133799003|3023799007|55112099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261102130727099003|261021121427099003|261021123027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	C9F8fJPeJleFIRg/Q35OGilpez7r+xIu/KaSUNy9hkXijKebqX5YpGCc8/UxRq/DbVL1OUlkkTa3sFeUfwhJ3k11ichFvDyCYc9yBlCJI1jN2dxBy7gJe0Ms9Gz/2R7CwuNuetZ5RyZedECVUs9zufCLRmy/9bovc3Hr3VK8jNMTraRdn+0J4dqDs131mjs446TgR2qjmDah2eLgY/Yj4anjg1GgLSvUyjMIRHn2Un5WlCr8Bf04gccg58JFKt63bGRyBYejeDDnPxWcM/HNl/n3bJbGcnAv0hZ4rrOpQlHVVIu2v/Nb11wXcUwuUU6LI56zDPN4mEtSoJjnEVA+RSL1dl3uKSactpufwRLnzb9PUZfYzKRUgxdQu64I9A1uvKDJbie0JoIiqXXoPsnqv/tfq+Z7Wum6ODBe1W7BQigGSAfpCDbaEVG3Vj0YQlPGrEUQhL9Up+XyH3MQz3fi/Y1a0/gaVLFZEiBh0vdB2NZ5fdXh6U5Y4dekmPmgkRJJosNiNBVxydGCd5JULIdKZM7AaN106rrMK+5B7nMc69OmX86dIDBJ9Q0i9eC9IiQyJvxqJmc75tqq7g7lIzTiL1/ZCK3BTarr1M1UkCQUHxuUSqeIDsRRfbTfy9X2V5l/kYszTeGEKarohEHRjw7Qd762WdmFv9rcliWtxTm3Lx9/z4ixKBJj2/vj0LbEz/CKe580PwaaSZO1Zh5TFN1YzBlJljRdLhtEbgFPSJ/4pxg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(1800799024)(56012099006)(261009223027099003)(6133799003)(3023799007)(55112099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102130727099003)(261021121427099003)(261021123027099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7qaOfrI+vi/Sd6ZtRxHghdsX2UoH3vyBtFU800I6ssl8yJGrVI9xHZnDS+Qz?=
 =?us-ascii?Q?kRAogA6LHN+xIp2ufMaLS0UwQokC1GP3mXjpvra/yR05r594Cg7kRqGy/mE7?=
 =?us-ascii?Q?g7yrlLUG8MNamD6YoSxbVQiT0qxl8L/boMwBEfcl/LTyTmIN7WbFGNd/PJHd?=
 =?us-ascii?Q?IQgT3JTma7GQENsTo4IRbhs+fgdkI5jX9xiNqSY7L6DxmI1ss8T0hwuZfp2v?=
 =?us-ascii?Q?lNjtSdbRzUxiyF3SFlw90eX8UA+1ThmO+EBCGnP4aJtn2PTC3uRzopeMqFfg?=
 =?us-ascii?Q?3R38Xl21sB5JCaQOWLTfcwpFRAbEx1Fv5a5lB0O6vSfTul/GMHZRSLTgsJ2K?=
 =?us-ascii?Q?rPklUEIMLpzfaz4F6iMe+d8hJLfpsUxsTXIyTkHEGhSX3+Iui4MD2yweM6xy?=
 =?us-ascii?Q?kqxdWCuF03xfIN5IdSpMm8Jp2s7efgkgoutdjoa43i0PW3mYCXDUu55Yynld?=
 =?us-ascii?Q?kI7gejn2xtZRFLKaKQNUXlvb0wbCsRn76zIWgO3wMX1u+gqitV3qObNsnr/y?=
 =?us-ascii?Q?8i9zJ0iOW2drhLB9yMeQSbJem65THiiBsGCWprYa/GlztSmeUzH6S6csHdxx?=
 =?us-ascii?Q?iEstmXKF//OnBWvQV1ukZNICuGZfnaBCzBU7wvPgXF+dBWznnWPSOnyrB9xZ?=
 =?us-ascii?Q?hLRFF5EhBh31C8ThXGJtolpukqA4QQyVCGUyaUBi4ahdgkXMdl26mEJV0wdI?=
 =?us-ascii?Q?CFWK+rvc5SlYo1RoU7M/cEOsYlpTp7HAV5iL2ZAcZcbpWbRUTWgCcAtzdSJA?=
 =?us-ascii?Q?xP8gS+6B0YA+XmkbZVWviC4xL3WIW3LWSb6J9tSqvJt/sXFlAvHsJf02IL7+?=
 =?us-ascii?Q?gg429IRN1d0G34oNZvqmKbZ9Z8K7WO/dvUdOx01piOIEWdrhY6+Xs2Eq3OHE?=
 =?us-ascii?Q?BQzNne+rMhN/3088LzaVBvYf5F7wHI6E8r8lKk/hZpUNueavKrzjy8rfx032?=
 =?us-ascii?Q?MK/RLiseGo2DFi5uHTIatIGEkfZKRd4RFnVVgb2zfxM6MBRMZutAf1iMeGRW?=
 =?us-ascii?Q?7Z6ezLmGpNW5mJzoS2Q5eptffWYolDn85V0Gsggv42AN3vQmS3/mPc+TcSxp?=
 =?us-ascii?Q?Zw5C9E/UXrKtSzaQ9uytswpuCC/mQFQJNvDV/sPIAFI9J8SSF6ZDhJI9K0dD?=
 =?us-ascii?Q?Fl+ai3Jn9pGUkcs2heC3vVZ5khD5DWSXXk+1vb3vA//NSD8UDEqA7vTx/GR5?=
 =?us-ascii?Q?c586s7noyb1NCFwgkY7f+4Bll0zk/9W0PCGsQYIAlmRoHpsCZvxpx5BPEC3B?=
 =?us-ascii?Q?0b/rwNhobgcztymzzxGfGBcLTIqFzA9RuWD9pzio0d+CCaKJCPMAusACilyZ?=
 =?us-ascii?Q?iQAjkFNKdeKmkOXdcayqPnC+TDXSDh/XmN8fEZ240Z3ObHPPCDoTUA4cFT6t?=
 =?us-ascii?Q?NYxqkI/b/XGPAaWsNU822aO0/aTtCB15jK9VeHC9hrZL3gCgw9uKEmRnBLhW?=
 =?us-ascii?Q?W6E8APJaMAd4yiMa5pvMSvtp/szsf+tTk3cV5U1cSpCUe24X7IeCHrtzv/a8?=
 =?us-ascii?Q?JDt0xnDfWSIa6ftHHXaTjW89lyLuqfOilaVHjk20D+shX6abyuRuP3yvgEni?=
 =?us-ascii?Q?qyNBXC3Yz0Gye6RLzJhDQCjKj7Nlv3qh4IqrGyyciqGXl2mv7AoNicoUOIMV?=
 =?us-ascii?Q?E0YaBww3d5PoIcCOIdhINOI564UmxHJu4KZMSelg5uQROZwH8259FXXZ7A/d?=
 =?us-ascii?Q?u9ND/cjn6Y9nr4vrdeIBDYZbRpo=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8de0dd90-e772-4565-24a8-08df5aed7644
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:53:24.9054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNYP110MB3075

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Adds command line parameters --setrans and --secolor which overwrites the
location of setrans.conf and secolor.conf.

We convert the paths to absolute paths to avoid issues handling SIGHUP
after our call to daemon() changes our working directory. Currently,
this function is used only in mcstransd.c. However, it is implemented in
a new file_utils module as it will be reused in later commits.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/man/man8/mcstransd.8 |  6 ++++
 mcstrans/src/Makefile         |  2 +-
 mcstrans/src/file_utils.c     | 54 +++++++++++++++++++++++++++++++++++
 mcstrans/src/file_utils.h     | 13 +++++++++
 mcstrans/src/mcscolor.c       |  8 ++++--
 mcstrans/src/mcscolor.h       |  2 +-
 mcstrans/src/mcstrans.c       | 11 ++++---
 mcstrans/src/mcstrans.h       |  2 +-
 mcstrans/src/mcstransd.c      | 39 +++++++++++++++++++++----
 mcstrans/utils/transcon.c     |  2 +-
 mcstrans/utils/untranscon.c   |  2 +-
 11 files changed, 124 insertions(+), 17 deletions(-)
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
index 00000000..89c54011
--- /dev/null
+++ b/mcstrans/src/file_utils.c
@@ -0,0 +1,54 @@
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
+		errno = EINVAL;
+		return NULL;
+	}
+
+	if (path[0] == '/') {
+		result = strdup(path);
+		if (!result)
+			errno = ENOMEM;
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
+		errno = ENOMEM;
+		return NULL;
+	}
+
+	len = strlen(base) + strlen(path) + 2;
+	result = malloc(len);
+	if (!result) {
+		free(base);
+		errno = ENOMEM;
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
index 0b2dfef1..7da19565 100644
--- a/mcstrans/src/mcscolor.c
+++ b/mcstrans/src/mcscolor.c
@@ -253,17 +253,21 @@ static int process_color(char *buffer, int line)
 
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
index e88e5cbe..002240c0 100644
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
@@ -971,14 +971,17 @@ end:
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
index 3db58a17..65f38718 100644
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
@@ -565,6 +581,17 @@ int main(int argc, char *argv[])
 			usage(argv[0]);
 			exit(0);
 			break;
+		case 'T':
+			setrans_conf = anchor_path(NULL, optarg);
+			if (!setrans_conf) {
+				exit(-1);
+			}
+			break;
+		case 'C':
+			secolor_conf = anchor_path(NULL, optarg);
+			if (!secolor_conf)
+				exit(-1);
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

