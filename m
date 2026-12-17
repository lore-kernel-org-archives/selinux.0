Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540489;
	b=o4Lgfuy7z25vidlDbmspnzi48oHi77eWT3+gj/zb/L0hBgF9ZfO4FBcuBgPZAEa+fPOf
	 9/d2R76XqqILV7IAYzPogAXLdCFNnrZw2CRMsZOi2tgle40G8bxaVNZHHJ3cJMKLETwG3
	 fugEn9yjuaZHf7QwDVb53IgYUIzqWlVvY8LqSwOrdYKKZ7yUDLSxfyM8jGyU3Pj3t7sZ/
	 0IAXp9RlqrmPMmjZ7n9SGHE7s2SzQxozTDWMK9XoLy7T0nFTmImwOJnYxHTucRQ7tUoPj
	 +1t9lfr+4if1MJjb2Oio9/vk99nbbYIa2a0YLjNUAGc9z2g3yl55MDN6qs8CL2YyR2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540489;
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
	bh=26whJi1QiolhZsf2XCH7ErhMK7MGtZb2ZLoIeNLf1oY=;
	b=NGHYE1d2+5FQQOS0abYUO+mj6j6dxvuEuUmc4YZOSwPWq+QxiQGfo/p23N1kh83eAdrv
	 U/pBrfnsaXXs0eQIWxB0DFrZrH8OWghpXG01Y7ZR32c3zlo6HqwGwDobgyWRZMfK96n9d
	 rteo2RB9vnIIycRjZMTfT7fncYzOvnkS7ZgZ3NQo3kr3dWDvZwlRLuxm8zwN59tFLIyoY
	 RHoKPfCa36C9wPyiP9pjH8g+nq9RWVHamQBArPWVUMrH9d806yNq8eA5f9hfGkXJYwW2j
	 k7d/Nu1XqfXjCT9nQU6AgtBbbCGEd+8snTGFGwOo0f2sA7ssdI2ydyX1pkUFoRHpx2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=YMMwKWcZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.40
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0040.outbound.protection.office365.us [23.103.209.40])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF654606A32C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF654606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=YMMwKWcZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=BYGDyO2YNWiJTnF5Pg6glFvAJIWpl//Q9xZLBofmlBRLv2C8cQS/oEtq0tbGEDxdD5GuT/1kP3leujgQ4ZDp4RsuLPflzpkCqQFMZCRNx3mX07X0FnCtaBzN/KTdhm8FWuJGIspUdcUa0OmK3G9Twbb145DKbDhxwxx6QU8jSxf4QVPSMvMpABt3KPAnT8Uu0coXYBshX063Bx1WrfKi+SQxEnZfPdoTUqeeAQ/dTrEm3WlV7/3CNvTh2Q1HRBhBYO3sZXM5RDI6bLEL43DcGxPIkTmxgd7+H+aP6MwYUcxVVgA8wq7q9yuV2r+NelK61apT+sN0HOzCuzQEu1iysQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=26whJi1QiolhZsf2XCH7ErhMK7MGtZb2ZLoIeNLf1oY=;
 b=edwAiDY3JaWoI/mtFBHaWDgpneoHkCIClDkuBiiaWZ7mvoevfHWx3cxqZ813k01xJemya/QsFrE5T+PthROluR9h4JuEiB4XV5NdzEYWtQqtHQfpODS0c4iE84/L7iHNupP0FfqLwdSXb1F+zrwQ4aNwTvImATzPEE6PCy7wVBeCwI6VfWXaRbKUp9iNxTFeSRyrHr0BhRwNgdjE1bPjneXErp8oz7xTR8GQ49aghfXTVbZUuicLhiUhrU//vfzhRK2TCJDZSecjCjjWklNZWCgb+phhxftMt+s08QI8kGvQLeAu6qUmqf4Xj4KHwBnP+hcIbiuziRJBi5YozSiX0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=26whJi1QiolhZsf2XCH7ErhMK7MGtZb2ZLoIeNLf1oY=;
 b=YMMwKWcZH8J1NtBpVNIwuJD8p68CHubqbD01REQEHoXjl46jP7EDgAR98MC8Tm/KGGEPlMT5RXM9xxyBS2H5mtKcOXxeCDo9L4aRBdVoTUBOKW6NOmyn50C5Ew4KZFMrtr9RRhRmQigF1eyXNDrByjcpwHzP3lcnlngoIA+DHxxymEExGKLgn5+uwcL6LbGFFt6m/iU6jexN1EfGtE1Io4ww4DYvzGdijMS95upc/BuweRfr0co4vABSu8ZSP0P7dY+3u5FQtJbWyb4D/Ct+C6E5XySOkJfMHu3Gkyr5JSrjWSHNojgbCGJcAFJl5P0/gY8m/0rxeWnW7bM5dFP6bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:175::16)
 by SA1P110MB2268.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:198::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 20:47:59 +0000
Received: from PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239]) by PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
 ([fe80::fcb6:58c5:2fc7:239%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 20:47:59 +0000
From: bsloane_git@owlcyberdefense.com
To: selinux@vger.kernel.org
Cc: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 5/5] mcstrans: Support relative includes.
Date: Thu, 17 Dec 2026 15:47:53 -0500
Message-ID: <20261217204753.1413-5-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0013.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1ba::14) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PH1P110MB1773:EE_|SA1P110MB2268:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ade1f6c-b0a6-4ef8-6ac1-08df5c7f08fb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|366016|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|55112099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|10067099003|261022075727099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	KsGMdor3Sxs1m6dNWD5/eSm3/HbdfiUyULueBLyh3cCZbUFRKF5b4taZ5rNrp5CvGJFEo1NNOpLesilHbMDefXZz0YRynuMcB6dADfF6J3y/omm7dYoB3mIoSDcX3rh5kcq6AsY7BuThkCx01kLvDbwdWQcBUBOCf8zpk05Gb7Cr9D8iX58OpRM0e7sEBl2gXTs/Py8vDHNN7nM3itVyE6vFu4Sqtk5/mFvSj+rlY1GKN9CAWp43cgVSVtMN0CpJpcnzdKC3R72CeIhYD4D3a7rYb349vG3yIUirqHyfxp1YuN2TsDC0Of93gnYexvI0HYHROV7SUfOmucjrvCrXS1fAbElUWuC5TFbo5uEipec+oZMIdvTRycCtp+HggWfCSC7odqfGgd1SUiIjS7SRByr4UvNFJnJ/Ik3DD0XvizAfdcrl1BD/s0r/la5RnoJem9nuDpnBoOVFoL3GYOz240QBs/sqPJm04RTGU+4xtAyudiIoqig5mONpRX2j1YCy6YEGVz2VMSLyu9bMRZJv94oO5LQCeos2EqZ/GNcsaGq4kP6r//rgsgP653NvTqDVTmany7aVQ0rcHcIPYCAMdH7Z5EF1D5eplAcQunRIH3h+skfgmITkApi7Qf0OkA7rp9HYF45yftv9in1DAsgwSuNRVoSiw4G/Db2abHVnX6CzCs1LfKl8K18h1RWJf/88L+o0YWQ1G0fKAlLKlQqdFb65CxBQFV8vq38FLzWA3Tk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(366016)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(55112099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003)(261022075727099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f1v8STrj4rLiyBLxe9IYoKDFBIxw67bI7o6TS5XlzK4XTE/OoDRdKVbOh0i5?=
 =?us-ascii?Q?VBD7Gq2HJLHF8J3yzvmGKH+ntMCLyEh2kJP+bhqLc2lwlsKZBR9TWh9vaEPb?=
 =?us-ascii?Q?MLHrlM5ObIbA2SxchGaigRmdhd0adEu6NhUoP0GjQmWSiPGFKKmLrebocNZm?=
 =?us-ascii?Q?jpA0NO/sKOe31wWIhaycJIwKWJL1+bzJOZtyF7U+bFPdhB6BHqSobx2/GneS?=
 =?us-ascii?Q?LNHVdn5rVVkQznTFUf6mmp2bEjMY6K4u1JMXFLOMMFHuTH7DqqQVz1WVTOsN?=
 =?us-ascii?Q?CjnIgftO1w0x+5mlc9kwaFSa7dznph35XpGQYO2xEa0EStk5E09q830aUf6S?=
 =?us-ascii?Q?rzgdgxGLeDsRH3ofkZtUCD51mOscipV5rAg7lOtd18fJF1tliU/bTqlURPnd?=
 =?us-ascii?Q?7qXucAQjstPRPQENZmu09gvYyUWfoqGBZz8uKH2gdCUIdEU3SwFb8E3oZAL4?=
 =?us-ascii?Q?Qi4KUU0a8TZUpJEVVvx3Qt9582BHn+ltjlnmTBtMTjQfS+X6uRPzOn6Geju1?=
 =?us-ascii?Q?BZatajvD0RI7k3CyOCxWDD3dOwTj6yLtJUXdWFmBFwRSrpPBUVrvlAZo/CdL?=
 =?us-ascii?Q?Y0virB1Ts8oPtuCvZkyfy4FLT13dzA/ZJxlYaDtMFD4aSJebvk55sTLqcwUo?=
 =?us-ascii?Q?RTxdWXHNIYknl1uAu0HkeTYlHKC+fdi4HKA2RakFliR2HYCGUFx3VLmAMXGA?=
 =?us-ascii?Q?J5kZL1J6qryaNQ3NC/hfAGq3S194a5zTuU1yaPLQS25eZvItwTtXnM+lsVOo?=
 =?us-ascii?Q?Z3cn6fb5tdfN4KpGSmZcvKlCTI3DxhO7d/A9yiCMKubFPVfbXQfE0iztuQ4R?=
 =?us-ascii?Q?kh6vVPYhwioa2PgKGBo7Lz/+TznOPCH1vQPw81Wp+O96V9Hftiu3ctKZwPj+?=
 =?us-ascii?Q?NT8OKCF09PhXxlh43kIFY6kIh/jA4gBhmdDrd+Ku7oLYfz1PDmD5w6F9V40F?=
 =?us-ascii?Q?epcY+Mh9Pc0vIT/uu+pDghCdyPdFQRugF8Y2E5uvCvRvpCIs31wutux6tEUa?=
 =?us-ascii?Q?7piHfdLLa7W5dyyBbeeFTZA7+yOTOOJZFraJYUcZGxiJpwcq2Lw2djqAvAK7?=
 =?us-ascii?Q?MNqhhnpmbSWSm66ODoDiPRaC4AnMhpth8BpVNrRYDjMqGSUiMJeikTm4y97H?=
 =?us-ascii?Q?oqLasjD/MTc+1MBd6ijkpqznF1xQw0nGVE4XJ/45ntId6n6I9IW+WE0E84EO?=
 =?us-ascii?Q?tPa0TaJH2rSaO1AgMFGkFKw9l0wGcDf0p4nMEORMGqaM47Sv3FLo1QHanwNm?=
 =?us-ascii?Q?MspdywoS/pVT//GqQrCEZtIxS4qsCkWy27Sxy0HbxDmpyOGxLNcOIRyAw9yS?=
 =?us-ascii?Q?pPHhgnfO/pt5b4t7PSua+2E4wsAI3tcsmhlokZokMy+y1qCuPvhXqe6pp2yZ?=
 =?us-ascii?Q?6G7nhgt19JJAsL9kziUJPpC3A5rVhGmadeaKLoTDwAgOapoCDV0hPrAZ3YfO?=
 =?us-ascii?Q?DW5ceR4f+R4+ulHLSBCh9nKL6EP5s6nwL27dGrffshF3tPnQBEoxT4JnIt+z?=
 =?us-ascii?Q?XNT472jEvdIos0fvsds4WynZzrpIowTBulrh66MZ5DwOmQIegtzJX/gz/vkR?=
 =?us-ascii?Q?q8AgvXPACyayBD9hed86vR4SGBNwLM0+zqKUnOgjUjPkzjnAPnn+7QyX6Mwt?=
 =?us-ascii?Q?gHbdOibGrWLICJF+QZ1VRkD+O8TVWPM92Eb+l/RBt2lSWVvuFbiyY9R3LzkM?=
 =?us-ascii?Q?bcAPKTY7e7O9o6WTet/vTjhGNuU=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ade1f6c-b0a6-4ef8-6ac1-08df5c7f08fb
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:59.2365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2268

From: Brandon Sloane <bsloane@owlcyberdefense.com>

When parsing an setrans config file, we now attempt to resolve relative
includes relative to the location of the current configuration file.

There is an unfourtuanate interaction with the call to
selinux_policy_open that was introduced in cf7f7f16e92d "mcstrans: search
fallback configuration roots for setrans.conf and secolor.conf". When
the top-level configuration file is specified as being within the
SELinux policy root (as happens when mcstrans is called without
arguements), but is only present in a fallback location (such as
/usr/lib/selinux/{POLICYNAME}/), then selinux_policy_open will open the
file in the fallback location, while mcstrans will continue to resolve
relative includes based on the original path at
/etc/selinux/{POLICYNAME}.

This issue only comes up for the top level configuration file. All
nested configurations go through globbing prior to selinux_policy_open,
and so cannot be find at the fallback location.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/man/man5/setrans.conf.5          |  5 ++-
 mcstrans/share/examples/nato/setrans.conf |  6 +--
 mcstrans/src/mcstrans.c                   | 53 ++++++++++++++++++++++-
 mcstrans/utils/Makefile                   |  4 +-
 4 files changed, 61 insertions(+), 7 deletions(-)

diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans.conf.5
index f63ffd0c..9b412803 100644
--- a/mcstrans/man/man5/setrans.conf.5
+++ b/mcstrans/man/man5/setrans.conf.5
@@ -25,7 +25,10 @@ creates a new domain with the supplied name.
 
 .TP
 Include\fR
-read and process the contents of the specified configuration file.
+read and process the contents of the specified configuration file. Relative paths are generally resolved relative to the file containing the include statement.
+There is some complication when resolving include statements in the top level configuration file. When that file is located in a fallback location
+(e.g. /usr/lib/selinux/{SELINUXTYPE}/setrans.conf), the include will still be resolved relative to the primary location (e.g. /etc/selinux/{SELINUX_TYPE}).
+For this reason, it is advisable to use absolute paths for top level includes.
 
 .TP
 Join\fR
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
index 2589ffe2..02fe3de8 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -31,10 +31,12 @@
 #include <pcre2.h>
 #include <ctype.h>
 #include <time.h>
+#include <libgen.h>
 #include <sys/time.h>
 
 #include "mls_level.h"
 #include "mcstrans.h"
+#include "file_utils.h"
 
 #define N_BUCKETS 1453
 #define CACHE_MAX_ENTRIES 65536
@@ -158,6 +160,7 @@ typedef struct {
 	int base_classification;
 	int lineno;
 	const char *filename;
+	const char *dirname;
 	unsigned int depth;
 } process_trans_state;
 
@@ -764,6 +767,27 @@ err:
 	return -1;
 }
 
+/* Escape the provided string so that it will match literally
+ * when passed into glob.
+ *
+ * The returned string is always a newly allocate buffer.
+ */
+static char *glob_escape(const char *str)
+{
+	char *out = malloc(2 * strlen(str) + 1);
+	char *p = out;
+
+	if (!out)
+		return NULL;
+	for (; *str; str++) {
+		if (strchr("*?[\\", *str))
+			*p++ = '\\';
+		*p++ = *str;
+	}
+	*p = '\0';
+	return out;
+}
+
 static int glob_errfunc(const char *epath, int eerrno)
 {
 	syslog(LOG_ERR, "Glob error on path '%s': %s", epath, strerror(eerrno));
@@ -865,7 +889,20 @@ static int process_trans(char *buffer, process_trans_state *state)
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
 		glob_t g = { 0 };
-		int rc = glob(tok, GLOB_ERR, &glob_errfunc, &g);
+		char *esc_dirname = glob_escape(state->dirname);
+		if (!esc_dirname) {
+			syslog(LOG_ERR, "allocation error");
+			return -1;
+		}
+		char *glob_pattern = anchor_path(esc_dirname, tok);
+		free(esc_dirname);
+		if (!glob_pattern) {
+			syslog(LOG_ERR, "%s:%d error processing include: %s",
+			       state->filename, state->lineno, strerror(errno));
+			return -1;
+		}
+		int rc = glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g);
+		free(glob_pattern);
 		if (rc != 0) {
 			if (rc == GLOB_NOMATCH) {
 				syslog(LOG_ERR,
@@ -941,11 +978,15 @@ int read_translations(const char *filename, process_trans_state *state)
 {
 	size_t size = 0;
 	char *buffer = NULL;
+
+	/* This may or may not contain the memory pointed to by state->dirname, depending on the behaviour of dirname. */
+	char *dirname_backing = NULL;
 	FILE *cfg = NULL;
 	int rval = -1;
 
 	int orig_lineno = state->lineno;
 	const char *orig_filename = state->filename;
+	const char *orig_dirname = state->dirname;
 	unsigned int orig_depth = state->depth;
 
 	if (state->depth >= 32) {
@@ -953,8 +994,16 @@ int read_translations(const char *filename, process_trans_state *state)
 		goto end;
 	}
 
+	dirname_backing = strdup(filename);
+	if (!dirname_backing) {
+		log_error("read_translations: allocation error %s",
+			  strerror(errno));
+		goto end;
+	}
+
 	state->lineno = 0;
 	state->filename = filename;
+	state->dirname = dirname(dirname_backing);
 
 	int fd = selinux_policy_open(filename, O_RDONLY);
 	if (fd < 0) {
@@ -990,6 +1039,7 @@ int read_translations(const char *filename, process_trans_state *state)
 
 end:
 	free(buffer);
+	free(dirname_backing);
 
 	if (cfg)
 		fclose(cfg);
@@ -997,6 +1047,7 @@ end:
 	state->depth = orig_depth;
 	state->lineno = orig_lineno;
 	state->filename = orig_filename;
+	state->dirname = orig_dirname;
 
 	return rval;
 }
diff --git a/mcstrans/utils/Makefile b/mcstrans/utils/Makefile
index 1d70b4ed..a3bd77d9 100644
--- a/mcstrans/utils/Makefile
+++ b/mcstrans/utils/Makefile
@@ -16,10 +16,10 @@ endif
 
 all: $(TARGETS)
 
-transcon: transcon.o ../src/mcstrans.o ../src/mls_level.o $(LIBSEPOLA)
+transcon: transcon.o ../src/mcstrans.o ../src/mls_level.o ../src/file_utils.o $(LIBSEPOLA)
 	$(CC) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -lselinux $(LDLIBS_LIBSEPOLA)
 
-untranscon: untranscon.o ../src/mcstrans.o ../src/mls_level.o $(LIBSEPOLA)
+untranscon: untranscon.o ../src/mcstrans.o ../src/mls_level.o ../src/file_utils.o $(LIBSEPOLA)
 	$(CC) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -lselinux $(LDLIBS_LIBSEPOLA)
 
 %.o:  %.c 
-- 
2.56.1.windows.2

