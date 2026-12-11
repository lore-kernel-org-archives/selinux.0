Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024464;
	b=mOu+VFxV/kQAV9t7wMMDOVkBEbIuDt5LHSJfr4V0pzsnrqfNcnTG5f1L4jg31hIE13+z
	 FBkuBZb0qyMEcw7Fm1LCeQfS+hgBEBWPw1L8/ia4tjqcb8oCDo06mFw3u5+8AlqlEL6DG
	 nZUXof44ezYc904//zRNHTdhAvDEJjhGK/94WezbKvgYok1xoZVKOGKKY13XoVlkdjYuv
	 5ZAeKm4RNYSrBZztD4c1BmcBjDJRyLorORpGeA5P+si+zKIE9SSa0+MTt6gBfII0cEN4D
	 HFvSLANfcqjWiiL00+irZEpTd8UrNtq/eXm1rOAik+Ke2oROvtWCHYPhBVlec7na6vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024464;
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
	bh=vE3SZG6r3flTUSgQ+w8Phau2bUn993n5a5YTitIXV+E=;
	b=mSwbdLjBld72oc5jhTEDmgiRIqCFg6pVF9ybOGSpX7WH8o0SQ0gocsGkrRlV/YAI9mSx
	 I+uYdsMrtT7WtijPfaxm8zLQiALv9hoLIGI+fJwalGNexZizpfTJVyi6zrio+mk8wL7D2
	 2kR3xaDQup5bMRh94K0ibGVkS4IpzThW9uXubH186ak3EhAJGFOBaUtlD7hzSie4XWn0A
	 BCmn4iHEpVdSEz5ewFgs97HKjrDNqMFgnQqxqQoc894k0+cI8KLkZLIrVrj2OHMoBtNeS
	 uwVqAlgxipvjlrEgmjh/p2wOy8FVX/RO9og3/p27m9SRuOOySQO8JdK5d/zXDwTy5XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=jYyZFkRq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.75
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0075.outbound.protection.office365.us [23.103.208.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CD9606A327
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 21:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CD9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=jYyZFkRq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=UFuzaPUXPvCY5gpEDrq8vQbHLNiikmULRfaYmoZKvxg7NjQ0o87XAuGd2Ncr56flO+p8oeF4pT2puVSaW4Ur6Ml41jx3CMkw7DKYtiQx2eMX5uNZQjrA9jcV5SGZjBuc7y4QNuChG4MQOCJqMthoYqmnBhcxVplULtxWjxhJQMoqgsQtibIBxev5AUgKMnelhwGoWCTO+jREk6XjgCt/zV4DnfFcbnKBP8Nx9KMJha42qHJJUdlL9TOKu4JVoP61DfBodLBqlQdbPFGYHzDU1PSGE/ljP5rrym+a10amoNDxjqM5tDOJiSQMCo1VyJdFFd/Qq6hSTqhbSpudKelEpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vE3SZG6r3flTUSgQ+w8Phau2bUn993n5a5YTitIXV+E=;
 b=tV+rVHH45v39G5T6kyFSz7fUX4n99/y6jRRvOauM7ewRpgxnSUQQi9ZiutOwtLRDkW9WB1PGKs7ytg432Em6okUL7Wpje6eLT2UrCdayzyuk1HTQ1KlIFPqKXAgpWCFScZQLUXXYMma70Q5nbEgNlfSYpC5J1SQATh2mBs+h1JreAe24TL2UDfa+grWQmDhu/49FYHkuYBYYg2/yhULa6jrZ0gImfm18PdqtQ5u/mgoaCKGP/ARdAC8Lj7HY/Ddni6dkhAWToSUDJNhmDR66fke78zDpXJ69UU/sdSK4sQqzk2AD3IHaoXEep2/pV7fTGoc0Zq1NFY1iKUWHOJg6/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vE3SZG6r3flTUSgQ+w8Phau2bUn993n5a5YTitIXV+E=;
 b=jYyZFkRq6ze5PzN+tFAZgSfhZivt4pdbLObVUyU1c1nI1Tf47yRtzoZNTBOw828kulcWMhCpAW7FFpIH5RPERHYq6YD7AjzJDiL64UzvIgvP60WaAx7dHYtL4buY4i9RRg/u3YEzjFjQiSYJ9ljQPlIf2ZendWTjj+SNXr4wqqQMO9eymYdY6O1g2AMFCuivb097KxMSAhmq8RoHWTxNDVNg2Rb51n02nVev5a84IsB57YxFwZidikya0NrvOQV6DRbJN84UUoJHyo71pZ3dpGT7k+U5FjrpL088D4JWK2Ju0evs7JuSrg6R3mBVnawA4eHVYwFh19V44DpMyJEU6w==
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
Cc: Sloane <bsloane@owlcyberdefense.com>
Subject: [PATCH userspace 0/5] mcstrans configuration parsing
Date: Fri, 11 Dec 2026 16:27:08 -0500
Message-ID: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0061.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1b6::15) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 9852567b-454e-4d39-5fd7-08df57cd9205
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|18002099003|55112099003|38350700014|261021123027099003|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	H6vrx5mccFwSlO2JFRCFhoxeXpjd7z4lflsQ3fQQINhSxwKtgtYC09UPRFNZz9RE5G2yv5/rRc14Zj9tQLXWKpWBJfd+Iizbe2YHfa2XdO3miTQojv8BoOBnAmegVX7AMRiMYkmn2+HmhKqZqaOzLVv/dohfmnj+HMZ63Ud82oSXeK33P2GaukkvwyF8RLVAGGzxAlDy5dDVPl6OXrMTe76rM/H4QthZAjjIrf80XhhpRpI7PLaPDzTzRjAYKXjISh4aKodNivJCKRSuMhHLCtmWmxz+mpsEhSvMxncioiyCVohfhGeBYBKnCt5udSQcopFSQmjJLDKK0/Yk91HF4pDHVVdDZDFUFPYmmg8l1He5cSYdEDNpiZTrbma3k+ChGlIHi8HB5wDvETNt6zeRb3VA3YpSx5HNeBmpryFpET2txhHvSpLfWpGPb8R6FcVBxJlAhreSp7ozotPS+jbXKp1/kaKOasp0iL5/3FdzgeYk9TwlGQ5lOUrAo0WmT1tsnJv04a24WJjch7+ku6VytBT/UnnjyYouyRLRSufG3SOKmi3e9v+eujpLXpxOiOIdRbRFwndAwU50RSsWynqTtahMcRJcnOwxkLdeqKbXspNonS9wibg2ovh1MreYFtOYLEi8Xd6ZUk1nYghbIl7OfI2LSJ7mRg2ZYMx+zu5wd+9elcrWScoL5QNQOh5/F5yi3yCkTeXoyvtM4JEv0LSdY1ppI7D02n2e2ZVH4SrasrU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(18002099003)(55112099003)(38350700014)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R0Nnq71zunXOwUWtovLoV1RrcJOykIix+NOgX0zpfYaYC89csER+9iRpSrvA?=
 =?us-ascii?Q?etOKJXrtfKUcnAE4GeKciCmUbFYZ7XlyqXOPFoQpzxWE3NZ+87h/06cNDRu3?=
 =?us-ascii?Q?K5hrqMo5xCib8J8XGF7pkigeJDyckI5hi4BFmtLztmu78RlvCULUc6FScSM6?=
 =?us-ascii?Q?g96poDYqwroObwaO2RLzClVVpU1r4OjXCStlnsr3OJqFtGHqlStNaov0+JiS?=
 =?us-ascii?Q?XbLXgQyHOyqx5oRQG9OoG7Xmr35FTxa6QWhGVvRin2Vam6Yyj5zEeRMzMmBI?=
 =?us-ascii?Q?CEuXpoA27WdNv9sM2Dcor0f7o5cRTdbJ/sb3JXVehX2OwB5hI9+jPrrg6O3p?=
 =?us-ascii?Q?rgNEGgaJ3aVtB4ZkpNOyO1EBEF/8o6ZDew9C1cMJ9ZQnJHniaPtJpRKqSxU6?=
 =?us-ascii?Q?HgV3VIWxurPpyVZ+3gmYk+NpeI7rgMrALgr7MjNMG1R6CMNUiMWXwDwdzVWr?=
 =?us-ascii?Q?0Tm8m2Xiy6k/db5vCjjmfABuoaLKaIq01M/kfsCKtm6BW7wm73L5wWweEUnT?=
 =?us-ascii?Q?+TICgN8g7YUTwlsnwM7nLta0u8ciSfCaZHME+2tLVy2uONr2fqh7c/9kbFic?=
 =?us-ascii?Q?t7za5tz7zdUH0VNB/PfE7nVFZRAyWGUsiz5E8v90Yygt7Q7ohF8PVJFA6mPV?=
 =?us-ascii?Q?ecKvva6k+8NmWSFEo06cOucpNrhnULd422SfJ88bPeGrUKzpYxQ0qSVVWKUu?=
 =?us-ascii?Q?LnFemd+eymQWOLg2ceshmC8VnV+Mp4A1J+q86l8R5hgptzHL8f1+rlHQ8pGc?=
 =?us-ascii?Q?VBaE8xezX3DYp0W4K6mhF9UbAjTVjtuksi8wx9r2yUg73hbcrCi6X/q75VGu?=
 =?us-ascii?Q?Si76AH/mhX4S1PPlnLD0LBUQv3bCoHDPVTwddnuzV2NdQwCSiNbWd+Pg/s5k?=
 =?us-ascii?Q?DFV6z4v0Ru/jbo9C2VlauUTqqZo9fEyNHP4D+8Z6TjaMk8aeS2D/pFSwFFGZ?=
 =?us-ascii?Q?WIMvJE/eTZwSplzIQTzsrYMl5KtZ4XEQlGvbdCa+sFgY1yqqUtu8BDFO02zs?=
 =?us-ascii?Q?dbr1icHcY1lLnU+/IUZ/h9xHfI2/jbUKgY9B53DA/kB9JsXxR8EzOwW7UMvO?=
 =?us-ascii?Q?vfrRrUwLe1BXiGVgRvb4KDI2xKGl0IDnvzMfaPMqg2Jx0x2woRrcSjRlrhcL?=
 =?us-ascii?Q?+e/dfFjwMVJG9KQWfuFHQt8IVNJCQQ+TenXfy7EOxWcMNRe7lbLP0zmd7IaI?=
 =?us-ascii?Q?CvvUX3VnovkTSuo00NNYFF1Fc6ZG4IB+vXT6JCkxeDo8DoBwNSZpWgmKK6CD?=
 =?us-ascii?Q?W7PrwwEYNHSW7Zr7kskZhBanxRRvAX2Q4aKdMlyoEULJbIneMhPhV/WFyyGO?=
 =?us-ascii?Q?lw5gjqssdYpUqrdZKJ0yDlIw7O4vXHtY0C7pkenZvlj9yPSzCSRE/nvJIIjn?=
 =?us-ascii?Q?vAf5XbooiVa8cpMyBC8uqKeFQyJFwP68GpvhQtnGyy3D4xRqcgOw66D0WWqU?=
 =?us-ascii?Q?03GJM1kqYN1D2IRCFW8unzTWS/KNk32a/1DMkFWxi68cn0RotimLupE1v4t1?=
 =?us-ascii?Q?X/TRFkGvFK1N7eXvNQr8S8kRFuOLYxvJ/xrRyNpwRne95aTVDQHxjU8awBay?=
 =?us-ascii?Q?5r2oOHOzmJoDQEpqEfgNCxZg2HsteTvjWWlfAVe/lE2rVwfIf/4wVkm1Y9k4?=
 =?us-ascii?Q?574dOaU8p8UQgwpF+g0xIiaELEHh0gwo/p1hRoVfzqkOxqmFyewZ+MMKGSR3?=
 =?us-ascii?Q?FVz0NjcZAVTgLZqo439f1HXm2tE=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9852567b-454e-4d39-5fd7-08df57cd9205
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:27:34.2235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2101

From: Sloane <bsloane@owlcyberdefense.com>

A bit of background, I've been working on enhancements for mcstrans for the past few years, primarily focused on performance. This is the first in series of patchsets sharing that work.

This patchset focuses on the parsing of config files. The biggest change is the removal of global variables from the parsing routines. The remaining commits provide some minor quality of life improvements.

Brandon Sloane (5):
  mcstrans: Fix reloading of setrans.conf
  mcstrans: Allow overwriting location of conf files
  mcstrans: Report filename during config parse errors
  mcstrans: Error reporting for glob failures
  mcstrans: Support relative includes.

 mcstrans/share/examples/nato/setrans.conf |   6 +-
 mcstrans/src/mcscolor.c                   |   8 +-
 mcstrans/src/mcscolor.h                   |   2 +-
 mcstrans/src/mcstrans.c                   | 195 +++++++++++++++-------
 mcstrans/src/mcstrans.h                   |   2 +-
 mcstrans/src/mcstransd.c                  |  33 +++-
 mcstrans/utils/transcon.c                 |   2 +-
 mcstrans/utils/untranscon.c               |   2 +-
 8 files changed, 174 insertions(+), 76 deletions(-)

-- 
2.56.1.windows.2

