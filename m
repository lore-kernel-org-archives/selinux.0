Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368019;
	b=HqrNQVomjv61UkZrrzFRG9NzS7p4M2DgGSTJMNqUyswUCODYyKtjGgeCwPqmHo9FSPff
	 hHKLtbrphlS+JnzKNoWoCG1ArSMaZBIvWHJg6oIK99mjhWsG+dImu6rs7AlpzBSmiZFqd
	 NIsWkoj2wbV2b7Nt58hLsZwu+WAy4G3G5GwkIjN5OgbPA4iMzOp5OxMCUmUj+aM8aL1k0
	 hfI5OhJs4ZvX66UdsBfJ/e6vSzOAN2a71Zhzhyrc3uZIdiAFfNV17sh4NgNPRfVKC5F7P
	 nk1IouSAA/f0bhwc1EygqaglzwwUbh41oyhmWwmyqATmsJXiikVlTbb/JCdH0KNZ+bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368019;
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
	bh=m0acNOcx8h6s/hZopdPeOXvsqhycoBifb6s0uNC+AIU=;
	b=ThegNkZ03OlJNi76m62mjJLN7PAHRkJ1EKRyQ25ucesJ3lTHO5xqKv4UVFsbkHzkashP
	 ura8nzIdf+sexdsNXFZwubWdMPvWKAz++9lm86XVq/deLOesC+YdRfEzLnGsebShNDHZ1
	 R3vNy+W9dr4W1B7/9MBSeLRF88kSRL7w5u+kWL9TvVULaOWFVYiOrVDvXc1eWGnYXrvSG
	 sTlxi9V05KVxzhGgyESK7XORBYoxOmQOKl51rJYVumBn2WSCJArR7l4A3gaHQd5ZBqE6c
	 DCvt7iM+eFN1oSRzgsYo7XwOy5EOQG2FdSpT6A9sc77YPXXArhoCS84uS36B1H0GDqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=gvqVQzwV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0079.outbound.protection.office365.us [23.103.208.79])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAAB606A33F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAAB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=gvqVQzwV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=ZZ0jiqqr8qxkvJi4pRvWifGKNOAw1tyReUqfFePJFtOHqybqc7V0pvH28EmpVJLJVAOZ+TKH6YcfbI/g1UeoudBnR6vtbt8+XQ6cKW4b9elrbSWDZ/dHePpK+erVSExAk7mYTSa3vIKNu9itHEoEv6JfcRP8IPT0jd1GafnDSVp9lgCBchUL/vkk7xHwIvy3NH2Dq3sU0kHrpQK07Vzg2OkW4/qXV7vZplbNQlsXdqlBUrd2rhLwkiOpJ2vL2ukMdRkrxKjwXgmWNoleluGRVcAoHgbFlMl6QJT6WAizDF5z3JTCh0DPccP2O/ieDzam6FnkN8QEjvpFsupD5XPHOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m0acNOcx8h6s/hZopdPeOXvsqhycoBifb6s0uNC+AIU=;
 b=iWXiEqUsF69JRbXvFZIwYS1HYxUqhRxXianhVAR+p06rjb20nrOZzwcCKBo3bc7yUBvefZWEYGGWhxLWkfxsOZM1g4oEDNEnIDFefQbS1u+qLDUM7oQQgZPbjWBAxvXHGoNFPjzWdNk9muKVQAXFHgTRr9FyyhIh+bKtPClqY41Omdrdri6aFHgD93YrJg8DiXKuK6d8lu7zzcblJT2qVmKJGGIW/ZJLsQlhQynBAL/rOjEWGcwajcdaTkgOswyHAexmMwCpG7GcPpMpGpUxXf7d5aW/kSDR8/YWz3AKUZBiLjds3HyRjVy8X1krvTKq2OKRL+g0wR47ZymI6nwqqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m0acNOcx8h6s/hZopdPeOXvsqhycoBifb6s0uNC+AIU=;
 b=gvqVQzwVgZXTSdPBVSVzP3N3zgEhuooBWqFid4KJyJe2R9V0DMh6WBPD9gv9ATFXrRvjPQabegb1NhIc1aTS+e+KjubHBdOZZ4Zm6d92y+Q8L+7Gg1R+u5h7z4yQYC/tPOAezl+O5mcyncf+lZIE8ZNsF3SwYwm5WC81O43dw7x6rkop1iIC9JOAnrqRCpzS99tl6j2jacAGrD6RgeTDFQhTGXECKl7fSlQE5rEEQulRR/JnAzKmatPVKnKUOVdpYgtBQJR19lTJXtUpqEUS5pmXZWrBUp/00sWN5EU6NvL4KW/wg+2ur/1wFLIRZxBD2fFOy4IVnfAXioxgBcsAnA==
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
Subject: [PATCH v2 userspace 5/5] mcstrans: Support relative includes.
Date: Tue, 15 Dec 2026 15:53:17 -0500
Message-ID: <20261215205317.462-5-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1P110CA0033.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1bd::10) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 6ae5c5fa-dd3b-4db7-46d8-08df5aed7650
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|366016|1800799024|56012099006|261009223027099003|6133799003|3023799007|55112099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	kUGkLGYlM6UB9tejW0vdxdf+wCZtliHaAg0b8pBf73cJ7zPmieMJ4LaX+o6H9HQ+Sgws8/ufyjqaRl6MQi7xHYdlx8GCAxPhqjehcKxORp72fP4F4zKyrDZCAf1rPzovJwbDN4wnvrP+RvRSYsY2offq8fKGNx+Ed6jZlv1D+KLDDBqc3meIilDMmnhLMiRlns5sEBM0IVAVRkSWMNfIrTY3IHVhJ+uqgH3ymQpv0HJPvSS5TWyxsfRdbiSvWAwbj5/Jzb1XV+pnERZaXIxrl9O2j1kwfDrmmjVFWahgE9wo7L85vc4QhxftuYbvnwPvjEzE9n/J/LnJKBq0y3H0NyNrfbYDvEbG1XgSyLVhn/N4yY0xX8anZENfmGQDcLlIMhLeI/Rv+d0i/QbcHa0uGl+XB1B2mf2cPAaQIVOpwaU+V1LUu1mkrFIR20w9lt4FrlLLtOTt2s5weqG0YbxlKYwF4BuLJ5+6WGv9mYDUtRLmdDgWQrK4eQxW+s9XqkHDjC3zwBjM1H2Lqdfcg/cRrGETs533Q7k5AiTFOZzRb14TARXT5C+li5ftxkZnWkoZ9PQ+15Q0X6FLuDK1eT6fzLGld+W6BV5e9flnCG9eVFee3L9OL1SjfUJttbPAQ0hwOZIixfTKQ5qIMJofrMSWpNbQmdCgCHc7ZpUHOW78/jU5B/WSD8IJ1a5T+dfwdagABVXeImSEJAty6mr7sXjWnQtFE0DjLwISqqdK0E22eMc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(1800799024)(56012099006)(261009223027099003)(6133799003)(3023799007)(55112099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BPLS7SaTV8oCEph66vecmMKsiY96m8tFhVJs9wag6udNVQ+1ZSZJ1KkhSBQc?=
 =?us-ascii?Q?nKmgjyG9au3Ua6hjpQdNvqODn7rlIa7tixTipAE3n2J0vOBV1tCw1rvyCekR?=
 =?us-ascii?Q?RR8t4sE/WETi8pRQx0f+blI9VpEURa3gFioSoBCjmfzFKVbujJmbIN4lek8B?=
 =?us-ascii?Q?Ph+sPmNa7J0aTHpuc3g8qF5n6qToXXxoaS6nz6K34jzjU9WiVqTa58t7O3BO?=
 =?us-ascii?Q?tZZWb2ixnKnCSCwzMFah1KiBRauVy/WmimJ9v4WVP1EbyuPelj/XAX89beGc?=
 =?us-ascii?Q?YqfgycxNl4GjiKuwe3T2JUfAVibPmhVNpZvh5qOnszVbZkqLjxKZfAyBq6GX?=
 =?us-ascii?Q?C2mU4cV0yQTIfUZxYhq6YsdEVx+poHZa3XEVbc823b5UGNcS+3n1jQYSChZr?=
 =?us-ascii?Q?uGWZ+UdYLNDzJvW189/cWiSEc2HPX5qdR0DOezVrvHNNpEysmBJeuzj+0uym?=
 =?us-ascii?Q?1W0pquT8Q7zglz8a5Y+M8foVFpyWLNgCStJGodZRTp0fxExlQdv6UnxgBgeP?=
 =?us-ascii?Q?SFOZ/FAObFB+XETJ5aPZ69PKNGhzzHDDKCAiCpVJfBgwNsAs1lo/ndhC5n3t?=
 =?us-ascii?Q?t0ROJCGWff++47LLdcq6feS8VZFcT+HrWEfir6XngStg5l9ODjmE6OP2b8wl?=
 =?us-ascii?Q?6i3pHnxDWeaILiNk4Jb4nlkaAVVLk+Zv5aIa3sUg1LtMewnJM+o+s4x2LJhG?=
 =?us-ascii?Q?vN6n5o10buVEUwIA4ZvXuQbbbpt+/jJGOrhpHZzgpQK46sXzgLtTuQLSkd9m?=
 =?us-ascii?Q?+oCYlBtns5JImlTn35c4febrfv34D1JvFqgvj6E3c/yk7zI5Mjp22bhuHTOu?=
 =?us-ascii?Q?E8CydAT94wxKGox1CrvIKFJsg05RVFpsp5gqqt7GOMZ3KxMejbCMnM9gYrIG?=
 =?us-ascii?Q?o5X18Si7PhYn9dG+W52/TpEcVDwAppavMhbPVCEDcek6C/ULPNfHJ3pWovBJ?=
 =?us-ascii?Q?LtC+sAeIGfIM/WmGYpE9PMCoMFSbkPPP8XZTHo9c3uzK0PLQRIEXgYQaBnBj?=
 =?us-ascii?Q?VJSwoYn09E85Ev5rq/WnImLQVLLyjafYe5w0qqqpPnHEBt8SHrHUsMVxTTxO?=
 =?us-ascii?Q?jtwyDM2sMVzt1awo/cbhJFWCAK0obFqoY7gAnZb9JvSX51hPGHDkaA/exQBK?=
 =?us-ascii?Q?NCz4xlxd+9L5tJv3xrAtkbKJm2dYtDpyDLX/U6PHsO+1oed7eL+uPvSNPiJv?=
 =?us-ascii?Q?Jmupk9cG4jr3HpP61hs91NQ4pzW4bDujnq5srA+zRvyo8Z3Xa9vG6YZ72aew?=
 =?us-ascii?Q?4VFX5Jia1Pbjj46DlKIsQv6togSH/ms7DzEiwbJwxyeMKsBNcmMFhWFgOTij?=
 =?us-ascii?Q?nuZdS5i9GWzO7iRjO8CBNf26kXMT/3a718k7AsyDrclFAmpjq4kcfQZRP4KL?=
 =?us-ascii?Q?EKTFcGid0j1oU/BnNjKV+CCm56UgJecafTGmbb3HBIVM0JToX3wg+34/I5Yy?=
 =?us-ascii?Q?01RYi2uFNrnEUN1DyNI4pGGc0zFZTj31MumfRbXvmAy9pPUDtInxKk6eaYjl?=
 =?us-ascii?Q?WOw6kTKU7W1EPTO8miNImDQiBwHOaQ70ThtdZrIK0MJIyGiVO2cSzBdhocYc?=
 =?us-ascii?Q?TvCMtDQXzBIY+yVb0MCQ69vdGCefAqzk6Xi0Agb5PEYJZTCkfPpVwC7FRajL?=
 =?us-ascii?Q?vYUduALJ9G3iCz7Wa6pf1uf3j6OSSZaGk6wM/oJ6Wh4Br3ex1zpj4/Xggwr/?=
 =?us-ascii?Q?gusEnqg+P6f+i42MF62t7oDD0es=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ae5c5fa-dd3b-4db7-46d8-08df5aed7650
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:53:25.0943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNYP110MB3075

From: Brandon Sloane <bsloane@owlcyberdefense.com>

When parsing an setrans config file, we now update our working directory
to match the location of the config file. As a result, we are able to
handle relative includes as being relative to the location of the file
specifying them.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/man/man5/setrans.conf.5          |  2 +-
 mcstrans/share/examples/nato/setrans.conf |  6 +++---
 mcstrans/src/mcstrans.c                   | 24 ++++++++++++++++++++++-
 mcstrans/utils/Makefile                   |  4 ++--
 4 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans.conf.5
index f63ffd0c..9edc498d 100644
--- a/mcstrans/man/man5/setrans.conf.5
+++ b/mcstrans/man/man5/setrans.conf.5
@@ -25,7 +25,7 @@ creates a new domain with the supplied name.
 
 .TP
 Include\fR
-read and process the contents of the specified configuration file.
+read and process the contents of the specified configuration file. Relative paths are resolved relative to the file containing the include statement.
 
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
index f4e5a175..2593afb3 100644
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
 
@@ -861,7 +864,12 @@ static int process_trans(char *buffer, process_trans_state *state)
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
 		glob_t g = { 0 };
-		int rc = glob(tok, GLOB_ERR, &glob_errfunc, &g);
+		const char *glob_pattern = anchor_path(state->dirname, tok);
+		if (!glob_pattern) {
+			syslog(LOG_ERR, "%s:%d error processing include: %s",
+			       state->filename, state->lineno, strerror(errno));
+		}
+		int rc = glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g);
 		if (rc != 0) {
 			if (rc == GLOB_NOMATCH) {
 				syslog(LOG_ERR,
@@ -938,11 +946,15 @@ int read_translations(const char *filename, process_trans_state *state)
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
@@ -950,8 +962,16 @@ int read_translations(const char *filename, process_trans_state *state)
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
@@ -979,6 +999,7 @@ int read_translations(const char *filename, process_trans_state *state)
 
 end:
 	free(buffer);
+	free(dirname_backing);
 
 	if (cfg)
 		fclose(cfg);
@@ -986,6 +1007,7 @@ end:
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

