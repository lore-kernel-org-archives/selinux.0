Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614412;
	b=FK7pVfdb+PzDG5FZnOb3OmkKQNBhzHdM3LmxETj5FvcI5dN5+KppnOvA8wqXLN23A9eT
	 EEN30mxOuTPBLbz8pqnjvABIcQRR0npEmI1ZPbo6xI8dkt1HG/WMiiKzm8xlnGCdw1moQ
	 rQy2uPd7trcc4v5AuQdkHqArzDJIg58+6IpteXfGujY6phsqLwco5gvsXS1XXEvnoHKxh
	 8+PgU/xPC+foxjg6vRqcerVNsJ/z0g6gY7DPDWLd5C2d1fYWrLBWSr4RmHThOfo+alSFH
	 8VGjE7JWv24swGOQQ2cvuDOcMTJ4Szb9eYA9NjzMlJErwpDmId9HSfInnrrhw1QO70A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614412;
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
	bh=fn5N9Nm4JonY3vx8RbY/GGZd9JvCZfLZFeL06MhVyzU=;
	b=Vxx66KljFEOCJ+AX+VysyxnR5xZbF1J4ObJJBxG6CMLjaEmfgbemHEDnLtcWenAyU6Lq
	 536wWnh2oxp9SIUi5DQQSAbnIEI0KYWm2NRSNkQ0YNoV29CKYJowmV9RDryWp3qb3VVHv
	 rRZMe4D98gyztSRZCU2+lJzACmNaz7Ujwm++IjrMVBuvBWE1Sku1dr2DJB9HV8TBLOcRA
	 QkyoXbgPnieckq80LumMYlUNV2/NuOG+OtjV0OhC0Ii0DQqCyPcy+xNuGKb6IbduREt3Y
	 r9dhXNNp3j37Oxo1kKZSi/KjZJipgWAV8u5baqPVCJM4M5z/Wb4h3XhWMaTECq69GZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=NoBNO5X5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.47
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0047.outbound.protection.office365.us [23.103.208.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0415606A332
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0415606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=NoBNO5X5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=gVlLqRULa7xNz3Nz3JTXPVMV5y+X/5tTdS3MeOBvI5rkuctD1c+W6AO4P61fL3keGKyhhWa1gn85RkK/uZAFQDurRLAt+Recr3vkYoPNE/Oeefu6UL0b78q1o2hvTNuvLEggHHmu5w5jJoSO1PhYtudD7VRhrEDwU/gdoTqE1AnL+GYFbU09bnusssn+Po0bJbyHuYV//3ZKvR2mPL9x3vv6BWbUHqobiJ7rLZF/AeYcTxTTd/axEtQo13odSKUSdhApeS6+lw3OmhJLczXft8cdFpfN0QDhVfqeZJ9AU5fSJpMlixOuP9M0m8mt49kr60GLc0cP4dpwjNkES+pUbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fn5N9Nm4JonY3vx8RbY/GGZd9JvCZfLZFeL06MhVyzU=;
 b=BxkudUWgCGv/BQvcXU3gpGFnkxNupGo9kax8GZXPYkGiB2AYL4ZOsUaSjzMeiyCoXV2Ljz2/krb0TIpQ/Vkc3PWXikfrxG/CAEwNR6fTqfDJQlxtry8SfvfAl79ZzNOt7SB7eHZcyyPjfNXT1wkqnmrSssAGbBzxtjl91iYvZ/7A/FTrsEIzkjrx8akQ+n7VseGEXEFZXoH0nduM0ret6YY5Olcg5D4L8qp29eFlkjDwA9bKJhe1mPD22kFZ+x+xFKhVI29Y6z+BxawsiYdltqe+JBQZAFikrbJJG6tKYkDNwMaSPYEWjaIQkg8UKMG3LIf0WXdlVMsEhfVNxlYaXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fn5N9Nm4JonY3vx8RbY/GGZd9JvCZfLZFeL06MhVyzU=;
 b=NoBNO5X54Ix9J6aixqwqRMehcksuoGb0yvB8a94GbEKH7ukenib+biFYonXhnEM6H7Lo3l3JlaikqxymYiygMqdDprn08W+2UULIZUJZLqkLYLnoRIvqFf0hULhTHCwa3ixCbPOIm0ef0sKESrWzHpDdKhobFpiQszxY3m+Y0XzUgmJV9Ore5R9pfer4Afci8K361r3Q98UwCp7P5VEAUbmrrcat/1s8BkJrR6hFCaZ9rO+odjjF5b7Qp/FBdsLqrHhJ2TS++2QIxvZGKJ6IaWjBqO3Uq69SG1k90HKHY+d3+e7Gvj7GkuhAWQ4308kO0i8dXwP3y8LQY5hOdR0r3Q==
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
Subject: [PATCH v4 userspace 5/5] mcstrans: Support relative includes.
Date: Fri, 18 Dec 2026 12:19:44 -0500
Message-ID: <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN5P110CA0046.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:41e::35) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 367f2c04-024a-4107-9c4a-08df5d2b25b6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|38350700014|56012099006|22082099003|18002099003|6133799003|55112099003|3023799007|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|10067099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	5KCatbx1VTpVo1NTQbQuJ7an9deWnhERaM04ctyqmehUgMmtouAwCPzWsAGJxL3XDq2sYfJjTqXQro74yYOeqvczw7JX9MjAcph5IzoNBPeosNfU93Nz7IOg/7fiq+QgOTtOe4cBXOwJ6AXOJ3F4s9B9GzwiLqFXk6tQItebQOMSsJKlNbXZCLbRVxb2HYdNFJrvpzOizyzeIjcPxxU0mF8lbEJ4kUy9vNSnN4GDfX10gWqgitfLrZUOzZ80ZbsPizHIUYcGQuGh+XHYE0pvSfNzBS+Urads1XJTaI4NrSp0WwmPfoqg7S4oKXPY22RajrDc5r/dSSWfJwdBOI+/Juh1yxKdAl53cPZykgpEzKRrK2t9L6BmdwV8MO60vscniiVEVlpfXXqL+pQNKgBgHrHrX3TZhXRHgFp6oJygJyzbMgKYXiCLeaU/SgQIwvBiedv9Ecc2wFBbNHwlyAHdMff3kAkMwqri+Uo1sRURNNU5TwAEdKJKpA5g5QfoPf6heBExUjPZgb8F4miv5knYcQ8YN2hKiZJezZ5BmCQONj0E5k65C0CrOxtF4N+McJNToofkE+aUmRbCd5tBq/Hfg1mud4tu0xoRhKfUoLeohPzTTfGc6w8OcWzDbYOjDcWty6Ww0mYBjAsxvCKYlKPpsu/sksPoeIAn4uFdKTSXL7tZTZYg1nFfOmN3Ucfc0XadRVLWg5MZHpuFS0x+hwxHvmOGK6yHeoCAxQsofQ6tvLs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(38350700014)(56012099006)(22082099003)(18002099003)(6133799003)(55112099003)(3023799007)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gtCMJ2ie0RT/A85d5gZhtgPQdXP4E8Pec+0ssBFkOZu1AMB3+UcWtXb4NR9a?=
 =?us-ascii?Q?ZM6rSYeVUojZ1zBwVtmh90DUIVb4/bkbYdbSxzGhr1Q866yKeX+Bo0QbUVur?=
 =?us-ascii?Q?+c8bqIlakjle/RKKWj/ewpqitCPpum6aNdV8rmByAHPXf8PlJch5bvNUWBkc?=
 =?us-ascii?Q?e2VOfDYhsm5ovhzFOtweeCqOc6xYnXPJBaThLpMRtCK8tI1cB7qbqBFLcoU/?=
 =?us-ascii?Q?rqnNRN4zQTumSspmlfQBiopwZ9e3Hofs8NNvUubGhCJ/mm3TSMJObNrn/p6C?=
 =?us-ascii?Q?7FNGY1XWcfoPIN3s3UPvDzM3OzfdmXCoQ/wme4+QhO0skLWX/JBA5FDunCn+?=
 =?us-ascii?Q?3bNmgnxWCUjQfITzg8IcgcdqI3ZatxvKFqL7aWgkUNbCu6ZhxQgAd6KceLT8?=
 =?us-ascii?Q?s2HfmzTMJRFqypVdICeWryPt5/KA7PhX+RQ01ppFErRfH2bIS5r3UJzgdvyQ?=
 =?us-ascii?Q?IN1fRLfLV8WMza1QvcnBrhMzY86E8G1/fzznZLh2d3/FCbSqQ3oubhgzg3Fu?=
 =?us-ascii?Q?3VM8fWZEzVCY6IwuR2C/OPlvlJZ0kiZCe9NXdvZw/rfgkxwswmpeBE4SNbWA?=
 =?us-ascii?Q?Tss7Z/PjDkQzKOMDbMXn6AGxf79ZD61gG1iYOU1XKXW9F9CW0ZW4iMnqRfwY?=
 =?us-ascii?Q?/R/lFAocmvfkcenQdtkqUV+plBJAjvnE1ORu9yevxgJhRrFVIZ5K8Mas0WzA?=
 =?us-ascii?Q?ltWvTC7zZUTEKRdR9/UH/GOfkpZP4pzph6d64WveRIWoQ8I+LM2KXco6IQnK?=
 =?us-ascii?Q?P1KEJ6SE1AmBW/zuJ/GaXjCGnIgRkdKUb6ttuAcXz0mcDm0fDpP30BcDfQ9y?=
 =?us-ascii?Q?Tj//EUEml+c9OvRZ7IbMGAT33lGvFo0pdVSoNvX+UOFJ0Vy8vRK1uPjoE/d7?=
 =?us-ascii?Q?OEjH+Tk95EUk3llZ09h7VTRrPpXyECT4ebQJVY0UxfMk0U5BPZvwCYTkXQwp?=
 =?us-ascii?Q?FDoIU00RWmjidsFlvyjQ2w6Wl5GP/cdAcb0sxiQemsURJlwSias11jWh8M0w?=
 =?us-ascii?Q?+bY1C+rjlFlnccYfb03vU6ZTlP74G4738Dwytt2t2ee0a+hfGC7lEXdmRQ0n?=
 =?us-ascii?Q?md9FfZdVwqswsXQQS27icmCqIFZZH1AYo1UOrUsI3E1FYqTzcjXfaEOzPu3H?=
 =?us-ascii?Q?zm8z/iSy59PzfuHjski/JP0mpBWVGYLjSOyGWRFgWJsJUb2RtPkMbe0zNoJS?=
 =?us-ascii?Q?iO2oSHa9zSYS8xrX9/kLOnfBO5pJQqwjXVgSOXbk67pAHJXGKZZ092CndMBQ?=
 =?us-ascii?Q?JoJDH1AJlVDYQqcwkdDRDESWV2doN5ichabXWgfQpiDrTXkI+1QVM7i9GrM0?=
 =?us-ascii?Q?YSb+VZBLLdBkD5pzIpRMk8r6/3cTk71YnS2II8qFhEINWvrIXWEvI4ed5J8p?=
 =?us-ascii?Q?75RdK96kA97Yq2YrCQFfekMTrtx2K5a75pOji2L26aig1VN0uGBeYVQ4oRiZ?=
 =?us-ascii?Q?ANvnM6mk/AtFSJ7ZEr5yIRSq+SW41R6U05rZZZWwopP3tpbTAgaLhAP+gwpk?=
 =?us-ascii?Q?PcOYwtomUZ2lKV/a1rf0f7khXJerXTNw81/Arxs5omebdVazXgMq3F2rv5Fj?=
 =?us-ascii?Q?ZcyRAV2GnIG8BU2joAgjl1KixoPVIXI3URNeCx7W1J3zOYLMy9PjHb5j8szy?=
 =?us-ascii?Q?8ahx92RBjEv5Zrd9zYN0UJotnLsD27DGzmHcjucdWiFV+7cqtXa6apLnJfyg?=
 =?us-ascii?Q?LvozLFO+M6XK9Cr+BHxiWCYoZu0=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 367f2c04-024a-4107-9c4a-08df5d2b25b6
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:00.8543
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB1859

From: Brandon Sloane <bsloane@owlcyberdefense.com>

When parsing an setrans config file, we now attempt to resolve relative
includes relative to the location of the current configuration file.

There is an unfortunate interaction with the call to
selinux_policy_open that was introduced in cf7f7f16e92d "mcstrans: search
fallback configuration roots for setrans.conf and secolor.conf". When
the top-level configuration file is specified as being within the
SELinux policy root (as happens when mcstrans is called without
arguments), but is only present in a fallback location (such as
/usr/lib/selinux/{POLICYNAME}/), then selinux_policy_open will open the
file in the fallback location, while mcstrans will continue to resolve
relative includes based on the original path at
/etc/selinux/{POLICYNAME}.

This issue only comes up for the top level configuration file. All
nested configurations go through globbing prior to selinux_policy_open,
and so cannot be found at the fallback location.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
Changes since v3:
- Updated relative path disclaimer for Include statements in setrans.conf manpage
- Typos in commit message

 mcstrans/man/man5/setrans.conf.5          |  3 +-
 mcstrans/share/examples/nato/setrans.conf |  6 +--
 mcstrans/src/mcstrans.c                   | 53 ++++++++++++++++++++++-
 mcstrans/utils/Makefile                   |  4 +-
 4 files changed, 59 insertions(+), 7 deletions(-)

diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans.conf.5
index f63ffd0c..14563c31 100644
--- a/mcstrans/man/man5/setrans.conf.5
+++ b/mcstrans/man/man5/setrans.conf.5
@@ -25,7 +25,8 @@ creates a new domain with the supplied name.
 
 .TP
 Include\fR
-read and process the contents of the specified configuration file.
+read and process the contents of the specified configuration file. Relative paths are resolved relative to the directory of the file containing the include statement. However, if the top level   configuration file was read from a fallback location (e.g. /usr/lib/selinux/{SELINUXTYPE}/setrans.conf), its relative includes are still resolved relative to the primary location (e.g. /etc/selinux/{SELINUXTYPE}), so a file installed in a fallback location should use absolute paths.
+
 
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
index 1064f9a3..60310cb9 100644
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
@@ -996,6 +1045,7 @@ int read_translations(const char *filename, process_trans_state *state)
 
 end:
 	free(buffer);
+	free(dirname_backing);
 
 	if (cfg)
 		fclose(cfg);
@@ -1003,6 +1053,7 @@ end:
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

