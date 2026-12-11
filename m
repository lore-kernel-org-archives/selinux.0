Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024463;
	b=k6qb7oSn24Rz6hUhULt4kwQpqqDELZ60Ot6HWMiiSescGsxRvY2rNe/UksawZLxgvxcQ
	 fXUwgPf1fzu4qjgZqF/2Ihz0gZiaF1Y8+SOmejZL4Q9PHWupB4NGy5NSY/6IgVdTYkAyx
	 MyRCum/deAcRSnHfouNFv6O8CILPNepKoXMLpNmVJuNWfMdJ1MeR765E7Q6tIdWcz9kX9
	 dV0cedr1tisKYglEXqZV0suZX0hdNnFS/fJF2wSu88COuxPmxAKDTI/B1kSZPxbdreU15
	 24+9LKwUyhxcgki2t4MEuANy2Ifo/iLBuQTzFY5+ChoI/zQvNBL5HwJbM+Woc2VQrqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024463;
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
	bh=+K3pHkWgeBwpPofgwjFstn++0lagDIBdUpMJG57K13k=;
	b=xHqkNgCT1s02Khnmb2pisQ8mErcdFju1raSPjIIgKKVE0EaOafMysh/72cK1uhFewfMC
	 fvfpX9egeUTS5jiRPZr7nmocljO6La58gOyIoamPLIMBREn8GiFT1leoZkShbuBQxNgVx
	 Ehmzlbp3rB52SaUVtDSoPBCTHqCJ7nWK/V6JXTBfm++7RKErLcsMk+CnnlZzm68Bu3uoX
	 biHSeu6Ib31jEy1FLCwjyKs8qGjyygyfNXG1bApLEDL4mVEjbsyE8zvVuv+dn2BGWFTuX
	 FGjsAy2WUQp2YkBqvD2V/7hsNkiacu6xk5OrRTZinDipPiVzunR9bly6yivlY2JkrlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b="C/zC5ocN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0075.outbound.protection.office365.us [23.103.208.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578CC606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=C/zC5ocN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=KFJqMqMPWPxAf6ZNmhmlglkZ25QJY8P8drogaaBqDdl3y7ofJUOn0kpyPjC0SB30Hq/txyKK8OyfP/874kzS/GOXmqfSCJHjkaFp1feI8z+7tweyv5Dh2WTY5PUm2fdalKKw/x8jcatyFbQqJULrcDz+0nC7onHGYNnDku95GVOOf6oywR08XJWYVil5ZRQWtZ5w1IWG9FLf90QgxwUVwuMN6eMOURLbhuM5l9VIitKTQY/F9RjWdYl5ceuVkxoYJuizUxiP83BKsdRgcQM3l8Aql2WRXiGg1qmFLN2a5DrA+DKiFfjVfmVPcPCWAseKkGWEU/gYpJBFNqoJZCGbjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+K3pHkWgeBwpPofgwjFstn++0lagDIBdUpMJG57K13k=;
 b=gnRHrjTxd6pNLtSWKfN0D5ZI6PQdw4VFmyyUHT9cwqyj2e15Ca2O7994VelRTRLdcWk0PKBr7Rzg4IU4EhlgjA3NOK+FgulcaOAfrgDxi9Dq5hVfF1V3gWCNvTyFN8/8Y6ssgWnXHNpAfcQyUx3eQFX1YjdszcK5KJxNWPvo8uty14BiK3/dzLmnDNPHCbmSlEv0fitxMUXA/LgucvKpcctowB95L8IQgFf6Yt7GsYXUJpEfz5SlT2SH184jMXqYa+9zYsCKAo1sso/vZw3XZ0oGsmdwWxeD034+TJNRqax9xXx4gRsD6zJfNNwpaKoUw27wWRgss5X26S0cThY88w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+K3pHkWgeBwpPofgwjFstn++0lagDIBdUpMJG57K13k=;
 b=C/zC5ocNj32TW2eeGurKe2GJ2CkpKG6jwW7XEFDh+SKNdZBqx5bUCBR65g8EsvaimOSd3tHyf7Vk56LWibpEH8eY+6dyLzqZkmtH+bv4OjfGmxLGCunPAcR4KfGfHIbyWzXUdmpZvbFfvPIF218XmQtdUYvzJ1154fdbF5JwneRsgaZF9buMSzdUBbGAJ8pyeG25axiv2q91XB+7qZECb4JomtEbQDa31B+HZz61CtG1MhrhlILPrC3pWqqQh/glsSiqPovKiJatGf+2Hle901i8wiCXJKiNjuNgvhiAQaZeU1B2tyB4qTekF8cQpsiGyZPIjNZYs/ZUS4RP+gTexg==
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
Subject: [PATCH userspace 2/5] mcstrans: Allow overwriting location of conf files
Date: Fri, 11 Dec 2026 16:27:10 -0500
Message-ID: <20261211212714.1174-3-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0009.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:161::32) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 5e367334-ffa5-4760-9000-08df57cd9245
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|22082099003|38350700014|261021123027099003|261102130727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	rrU/fHNc690+LJw3dqbVj6YfNYDQzD3vd4oDG66jdbuie3mRH9QU4ZKSx6h92kKNvlX0PNPkTLAIO9q659mIc05TbgBEfWpGm+qdFOnY5hIR0wzEcJqMtHFavPx81ftkxxAWm937vLKnohiSEnJO1H4OsifgxR+mz1iqzL1YrfqeziDdQtFqEeNzebSkc3aksFfXsruXOoW7qrsCR9r78Ql//9X0v7/DPX/YbR5YarPqKl4XkLFLCkrCGazCPFvtdtSI/M6OsJzDumU87+4l4fRj/F67PLr8GbFtm9ju0R2I6iEtUaW6y+HsMQjK/yLQ0NwvIisdU5X38UFOGL2072txVsq1/Bn4nssSWOTDOPZefqCxREZ8m5HRc/z+48suB9KkhWMvZICIu3+H8p536cQlw2mL0ZaOFLaZBbN9Sd8DaY7vxZIopPaif/h7jBczWzcmkSjHOOCOE24AUUOtof1nfiyvtWV18F1fApuPL7mCIvtPxHVSBFM11R+lcWrWe0abrye9S3WpXISJSTpC6EKgiELuO+zzBKU8+IVxsRYMpOrusCdg+VfHHHmJk881ksWIbSXgZ2lnuo1BmjLdlClbrgslG0EGq89VZsUmo1WDIRB+WrT0WCWJhr2VoTdZE4LLQduwV842rV2On9mbctbqEo15rLswl8dJMoETcyuezdG4aSctTZUtYbFHOl3XMtxyITX0Q1pUaBinacOh9EOQzdj0klbPFsbWcrZMuJQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(22082099003)(38350700014)(261021123027099003)(261102130727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZujFKhdMta2CZi26VH2Ncx8RZxJMSjnoj/5XdOgQPd6dNuCKp5PDRUlib3Yx?=
 =?us-ascii?Q?pDxZtCOxzd3X1BnuHYLIFig/elOPIUIk1Pp7lQhGHM5RvtVSmpivl4j4aeTK?=
 =?us-ascii?Q?jL2XzfcgQnf6rfj9dW9BUAXiJKl6K9t6HV0QQLyprRqn9BiLPPbQwGN58ek4?=
 =?us-ascii?Q?cXsIpOEds3E56htkwQZQCtQh4t3X585RFTnf/0gK6NFCTVIFWP3mIipaZjfo?=
 =?us-ascii?Q?WjheeMNUM4KGsm5fiJFi2Z9KSjjLsOOIBv8cP+klUNof3iZ5C7+UJnwPA0nv?=
 =?us-ascii?Q?Gk4fKbMq4HMgp8DNeJjwBlk1Euu4vQgJ70hRkNnjGqgpkjG+Hzj67MVBQ01I?=
 =?us-ascii?Q?VibtD6Iv/kOisJx5U8EWMPym2ihE1ttwqo3axgUQBTTIj1XsiyLOO7byuLz/?=
 =?us-ascii?Q?tNZzbZvr+oZcuy1wzmjUGu+HpmXWz3ascJE0mp/qY5JaO+tM9odFWiiP13Mk?=
 =?us-ascii?Q?RBvC6juqMtRWrgwnYULo3tIjx6Bvec5p7wc5mJv2gulnBczru8W78OxaN73a?=
 =?us-ascii?Q?IaTXVAAJebM82Rva0/QKs5Jw1L6MSXxler1h8fUZmbO88nGoPxF6FKPbCf0/?=
 =?us-ascii?Q?awjdsy63nLMSPA0TpNl7RN1119RwcQLybJhGxJxaajsDojl/blcp+e4SCPwM?=
 =?us-ascii?Q?6cNIMZefJ0htaLO5zYymnaXv1fDp5zSnn4m6UjixvpWnxtxj4/swy0bG7kdI?=
 =?us-ascii?Q?qtkWHI5HXmPD9xOI+udr7WbBQDwjAo0wzOIongUtnYGtl4xmX8RduMVYWGrz?=
 =?us-ascii?Q?WWUjIlDPF/Y/0bSqQab/6wBAOTHWo6qRF719+BXjLKTsXnreHKPOY2nptWgl?=
 =?us-ascii?Q?AeP/NnI1OVuQ6m4sQ9WwK9o5/TaAVmrka8i3o+xF6S6Q5SUo4IyXp/lRreu0?=
 =?us-ascii?Q?vJgpYkLmF+agXMLP3dhFdgUmSqw5xRY0LJ+iflTUZn0wB2R476nXrQc3xZ8N?=
 =?us-ascii?Q?o6ys76QLXuGkROqcNZ9NRp4ITR8ZtVLNnIZHAt/9n9nPvR4/Yczn1JxM+l+q?=
 =?us-ascii?Q?ex+B09MUkOfR+1CzWXMBTpl1b4d5fWQslTQJIBwit2YxAyaeYdR+tYR/XB0+?=
 =?us-ascii?Q?WUFQ3WRxaVxBGSrVt5XVOVsh2KdbGHsiXjmDnbdGZQKSlH83vEixVUkuX3Yz?=
 =?us-ascii?Q?Why+S4aJSRAx01aycGIOHztKkn9GPp3uqrT+btzdT7LcQJmJ7aOF0Mez7pK7?=
 =?us-ascii?Q?e2voK55PSegQJ+uYDUVbGa4IAGETgdbZiD5sP0YhwmU+xFA+zoyZjsq9Lw1I?=
 =?us-ascii?Q?aC3TZOVtcRdQ9F+qm7vZic8V/y5+1JX8q2UOXuuHrTyjZRkoEMgnhDkdhWGA?=
 =?us-ascii?Q?BCmhfBHNXBiC050/KErvXjrFSwUskRENoIvCadAJIJkv/orrFpWo7lS2/d7a?=
 =?us-ascii?Q?K8esFsfKrxLHkJXCxbNL6IlLHzQWtNCLkoblVVFZuXSGt3dVypjcHpAfipdx?=
 =?us-ascii?Q?v58IucbZYWuxR31JXwoJrTUU/ekP41D6cnYRAUnFNgk8KRlueaF61278U7pG?=
 =?us-ascii?Q?biQk2UExcWzefUrk1ErGmMmBnkNRiU3E/3j1qFY3U+kFksadE9L+WRUwlaTY?=
 =?us-ascii?Q?GyqFm79N7H38GNVTkpEzxASfelDdn25iZDIfxScacIOQh4SZOGlrQtov/I3o?=
 =?us-ascii?Q?naEqViC8dlR9PaR0yfZTvavmLzo606l+YiPTeUtIpqCuEZGEPG8abecXHEG9?=
 =?us-ascii?Q?sew2h6kd1OUV8tsHaJE4Ok4ldTw=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e367334-ffa5-4760-9000-08df57cd9245
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:34.5547
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Brandon Sloane <bsloane@owlcyberdefense.com>

Adds command line parameters --setrans and --secolor which overwrites the
location of setrans.conf and secolor.conf.

A secondary benefit of this is that applications that link directly
against mcstrans.o can programatically set the paths. This is probably
not something we want to support, but proved useful for me in profiling
mcstransd.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcscolor.c     |  8 ++++++--
 mcstrans/src/mcscolor.h     |  2 +-
 mcstrans/src/mcstrans.c     | 11 +++++++----
 mcstrans/src/mcstrans.h     |  2 +-
 mcstrans/src/mcstransd.c    | 33 +++++++++++++++++++++++++++------
 mcstrans/utils/transcon.c   |  2 +-
 mcstrans/utils/untranscon.c |  2 +-
 7 files changed, 44 insertions(+), 16 deletions(-)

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
index c8ca4e91..894c5cc9 100644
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
@@ -984,15 +984,18 @@ int read_translations(const char *filename, process_trans_state *state)
 	return rval;
 }
 
-int init_translations(void)
+int init_translations(const char *translation_file)
 {
 	if (is_selinux_mls_enabled() <= 0)
 		return -1;
 
+	if (translation_file == NULL) {
+		translation_file = selinux_translations_path();
+	}
+
 	process_trans_state state;
 	process_trans_state_init(&state);
-
-	if (read_translations(selinux_translations_path(), &state))
+	if (read_translations(translation_file, &state))
 		return -1;
 
 	process_trans_state_destroy(&state);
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
index 3db58a17..44afdabb 100644
--- a/mcstrans/src/mcstransd.c
+++ b/mcstrans/src/mcstransd.c
@@ -1,5 +1,6 @@
 /* Copyright (c) 2006 Trusted Computer Solutions, Inc. */
 #include <errno.h>
+#include <getopt.h>
 #include <poll.h>
 #include <signal.h>
 #include <stdbool.h>
@@ -60,6 +61,17 @@ static int sockfd = -1; /* socket we are listening on */
 static volatile sig_atomic_t restart_daemon = false;
 static volatile sig_atomic_t terminate = false;
 static void cleanup_exit(int ret) __attribute__((noreturn));
+
+const char *SHORTOPTS = "hfT:C";
+struct option LONGOPTS[] = { { "help", no_argument, NULL, 'h' },
+			     { "foreground", no_argument, NULL, 'f' },
+			     { "setrans", required_argument, NULL, 'T' },
+			     { "secolor", required_argument, NULL, 'C' },
+			     { 0, 0, 0, 0 } };
+
+const char *setrans_conf = NULL;
+const char *secolor_conf = NULL;
+
 static void cleanup_exit(int ret)
 {
 	finish_context_colors();
@@ -416,12 +428,12 @@ static void process_connections(void)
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
@@ -463,11 +475,11 @@ static void initialize(void)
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
@@ -549,14 +561,17 @@ static void dropprivs(void)
 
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
@@ -565,6 +580,12 @@ int main(int argc, char *argv[])
 			usage(argv[0]);
 			exit(0);
 			break;
+		case 'T':
+			setrans_conf = optarg;
+			break;
+		case 'C':
+			secolor_conf = optarg;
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

