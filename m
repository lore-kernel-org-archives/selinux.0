Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540490;
	b=fEErpsx3R4mmgdwjQTG+/IjQYMmB1mhXof5jD3KlZYnBPZsBINIUB7OB7Bq/aB41yb6M
	 G5MoxS9vPy5dgzLtpnDO2QE/QCGAvZfFRQpE1VZ1ujXaRUE3PirBU28eu9svJ3CgdILWf
	 FM7GwU3j4iXGotJMICZHQRvJ+nOOajimHj2bdFUx0yWXCNA4Fz2KIQYl4MsA51T9tBmIV
	 QK+E0VFev2Qm6UX0FdUvD0m4oRD9vDB3JXkKMIKHWaH2LBVnfMW7WH5CNibQdaK6JSm5B
	 L+OGac9FOE9Kl0MsRJ62WZBjfufTVAX8tvVmeSoOxwTeyv/gopPa1MkcNYtP4SjTuVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540490;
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
	bh=gcXeHvxXLeM1yvhUvpSbeWjEePabgmBKkoVsFSju4S0=;
	b=sD2otXP26JfRD6ygDSd72m40fi5+p4/YH2KE20UuaTI0CrZdgHSHk3ly3hbE+9EwQerS
	 WhwJewarWRvwsKeaCeAuMcJPbBpYI/8c8eEX57Q0wLCLoC4Nbe0mWYrEDLgeJ7JN9hwJ1
	 80/Ej/TmK6UeYZwknaCkUnhpaXcwxKYVjVnetJzk00sF2WfGtJiNCxOoFXl4Ajrbp1drg
	 tiU+Bw1ga98JMGoGysUrFoKF71x1EeeEplQkQ7MZIs0XEPI6JLnPwdsC/GIHMJ49VquU0
	 2SMWN4lcDZ9FL54ONuDiflQ8I/xXXz5OSe+vYnM1Im6rq6bmGjOVAudLw/+ChiQ5Arw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=CL2VPebJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.40
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0040.outbound.protection.office365.us [23.103.209.40])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA4E606A688
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA4E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=CL2VPebJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=rNxtpFjsXlM5as1qOGSBKYP5tsSzsX8UPvV0Qlpmo3ut5MLGzShdxIWRR75gW59356xkSiwVzSvttX1cO2gqsIQqCALakzLfAVLd9Bv8KfOZcNfMXT3h392fkerUTYIXq9GsC/6Z4+JIrvhd9NYquNtUdW99ylaKPmAdrC2LmOe80rTPDHToFei3pdBZth0qZvGF8A+PRhcYBeADeDds0Kd9Ha4m6M/Yq37KtJN4hD43i0FMAazvScr+vqh7ig4ViiaSnouNZGTv2TKPOIokK9m8Hu0sRiqesK8wW/75furVaGnJRQnLvM2sWiUslJKaGhT8gmYFu70I4z1B47xCJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gcXeHvxXLeM1yvhUvpSbeWjEePabgmBKkoVsFSju4S0=;
 b=skeJwOtdfCup2hektsCY3C9KpI5j/u3asQXIllTk4i3+oWt8n22d8si5BBBcsl4PR41uxBSptnysD8pW9hrRE05LlGZJAdGk1rMLmEL4AzQnFwBeyQMgZhbI5R/6OhrfmMne2SC1fBpUzwsX3PHnDzF4+MPEWnYVg4j2qz3md1uP2nFjyCc0xA9naHbdHYS7tQhKhItOeO2yLeoKfcp5VBlKA6wmfNlt6k/o/Umu/8B3SYrgJWxviSY5TAgxyK2zAnfqCp53jCK1uT4RaICX22ug0vjBWKUh5+I0tDpgvzAvB5x0V6BmmdVCLZOE/dPLwWSM/wBhhHgqgJ3hH2Sfwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gcXeHvxXLeM1yvhUvpSbeWjEePabgmBKkoVsFSju4S0=;
 b=CL2VPebJCOOaMkRc772mWLFdzBAaGjltZc2EfQ/FWHjIRCWxGgihPVnWYWEM+YhQaanq9wXMI0JnKWdg+RaU35d+OS897r5oduVZz0Leq+iYOWKuXK8WwZgfCGZfOO8ekmxCoPlSOnMFmOk40OBqrggWsneWulKmlv2uOx9TUIDhbTiFZBo2r1EEnj35+TkYIeIb/8uVD2PO/AZvT94hb5SBpuucjAxYEP3/3eao5pQSfdfGTdwc7UOP2VpvM74u6JseOtz5L0SUFwblz5CEvxX+MDGCoSrgRDfB5fr5InDPwLEpo0d5vNDsfyv56P/IAZXlmPiTMx2ONKq5SQvO9w==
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
Subject: [PATCH userspace 4/5] mcstrans: Error reporting for glob failures
Date: Thu, 17 Dec 2026 15:47:52 -0500
Message-ID: <20261217204753.1413-4-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH3P110CA0017.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1ba::13) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: f05db44f-7c4e-4c46-8870-08df5c7f088f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|366016|56012099006|6133799003|18002099003|22082099003|55112099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	NCC3FaoQ/JeMDSodBh5654cZHBkWb0sDZO/rM2pP4ZgVVXbpNFF3IZOu31jvzfphbFC+fHwn8PjKJ7loGdgGFbzmLabbOYXqm2CCyQWdWH0vDMgfCN/TGn1OL9v3bGq81xUPRVH870y5EpoPI53NfryM9MXVlHikYBcgldlJ/anFpII75D7huKCSKDKRQKmeQsTb8amLHquqNHymG8cpZqMmmSe5FJXVCD7VG1W/Lp/gxgisadZDPUTGeJYOsstQW2TfKgtVELwEUoA+QLpKSr846vyx73ksO5/U6J1vSFMLP32sNyfZjmt8QHDqklJ7JG325JMp17LG+L6yGDyRFwpH7IC/egNUD1ABDgGx8UK8c8s2sVBxKSjSeIEqncM2cTv6Av0GaZnsLPZMeRnPXsaraG8DPQ5p/AkKhsTMv0Y08bIiwOX/LBTZA55rMDda24vk3ldoJvv/dQsxy8/8C3276xZd0QB8Q5AgE0wgRLXF6yKZF6XH65S7DJzSmzoqi/bNYBLP2UnvzBsf0+b7QGYo3lZb2NrqyHYziQUkAP74qkBy9CQhYUQZB3Mp9g8Q7RsnQUwJ2WPsRFRzlNjX6bHt2zKY5XBvOoIwW+36BaRdZiepPFenmw4/H4GaafmBZs85l/ZzyPFi4o2OvovKDNzIP4V38I8sDYoI4SiRm/0JPGRc85MfSDTK2Lx292fgwS/ASgnuqeShFuSeKDgY0isGEPD/J45DwfpJyc7sh+s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(366016)(56012099006)(6133799003)(18002099003)(22082099003)(55112099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bV5NxUreAFmfiWON9gBJCIe87L64HfosNOioI0X07gjookRFv6YlM2/v7b6f?=
 =?us-ascii?Q?KkuhMWvFFdC7H8uz4YEUNE1Jx83RqSMXiDhG5s33zZKgxCuIZqR0p+pBMJ0Z?=
 =?us-ascii?Q?4dbsOdiFsDNZxsFdblixQZcEAPU3haMc7S8zVIu8Fw/geXO91QxOy+/BlykQ?=
 =?us-ascii?Q?t0F55TjcbfgEGQvOz/Fl6oEOlbyjUa0ensDvMjtaGD9qa51eK9JdYWsb2dQ6?=
 =?us-ascii?Q?wQBVs34wB6ffAymAOF20NWdUswlugPUr92z9sdOpVx6VjR2XNpu6RrIO2qye?=
 =?us-ascii?Q?HSkIJPos2aU0fNZFCONL0Ftn4DvwQ+RfFUCl6WdnMHqtF+JYjY/O+w2eF679?=
 =?us-ascii?Q?SYCgfgMsJRDRUOaHm9+M068xa9JDkl+zraALHxRRvX6i5Nf9bS52r1jMIWYZ?=
 =?us-ascii?Q?seXDnP4TrXENrli4Dru+xwKgnMQpDCHRHYna4Keshxcx0dCtjjDWh75tN3vb?=
 =?us-ascii?Q?RB4N9tYSWKlAfWi1y1el6XyrU9KHsM2ERY1pKF4TwN9UZ88G2rmCpYqT2Wio?=
 =?us-ascii?Q?7tWfzWKafLAG9CdAQRAIWXHDrOhCyvLT0QIXJdjTJnMCRhblhSQOny7xF9Kq?=
 =?us-ascii?Q?UYGFxI49YL7rliNW7/jAuto0hJeUNSN4VYDXxzLjJVBusSp1l+2EcBym7C9Z?=
 =?us-ascii?Q?df+rbg06OW6jTqR+eSbmeOH0iOaFQSKtQ9tdythYZAV0XQFm1I9cmsBjSWyH?=
 =?us-ascii?Q?/uwVaJ8vtgeT8/0e2eOZrncIz+jvaNI0QP78Cku6WHe108bwQ6rzOVB6dzXR?=
 =?us-ascii?Q?FdGkOteETub8AVW4L6BaJLPUuCWDS4c79JInXum6L54ijMnGLejhRTT5yI1C?=
 =?us-ascii?Q?8AW/8X/uDg+y0ytZuT5XBwzbTeZlMlrImJxqj9EnSDBY2iVseL11K9mgnk7p?=
 =?us-ascii?Q?FYCEjVZWJINOSKShDfVNStM1/g+HQPuQM5ponCV7XlYkSf14V9V2p/4z+ImD?=
 =?us-ascii?Q?ZUrFEC1/AezNxWyMnDcIrkxvWg/b5Go9RS81YjS1VeDtqBsAIX/qweYMkEas?=
 =?us-ascii?Q?SxDxC3yFWux7ECr+wmho0W59cNyHsbtu52+qPE/TYsYHZkXR0BUly42HTd7q?=
 =?us-ascii?Q?vd2fERU0hA4gKjDsUsu3yvb3l67252GNTgsVdFSdYdKh4wEdzde6O9m6hB65?=
 =?us-ascii?Q?aqPYCDijtBOu+LQlMop8CuMtZmgAjMAOOfj3BLCU8TzDTaZtHjciMV/N9MaM?=
 =?us-ascii?Q?kDCLxYld9wN7fB9jxUtPnMyfInua2ZDhnszwf9FDb/poiK73iDOpoSnZJJIF?=
 =?us-ascii?Q?eXOVKlfPYRueIy7aChUHRAfjlLi7k0PwvNKWxv5VhxVd7gXL4VXHXC6wRCpQ?=
 =?us-ascii?Q?oh5C9ERj0R/PV6RLspfBZSqKzYzCIeeXvxzHAbWdnRyEEJDiXSDOkF+5nIpJ?=
 =?us-ascii?Q?dGxRqftZGeDZ3EE8T+OgOQfnxd+azw36UEcUjvr210i+2Ia0Wcd1mqf9EjQM?=
 =?us-ascii?Q?o7Sfo0fEMHIYx6C/7JA0WsdL8iFVB7rbrBkEqtsOQ1odhoGeoAmqoXHOMZho?=
 =?us-ascii?Q?MrCDrEnJWz7wSPrNDSLQWxT11KxNRVfTBGA5tfdhQDVnUbIRh9HhN/15zBge?=
 =?us-ascii?Q?X2FMC+uyxGZyIApOn0u8XVhx4W1kxL8KSckAOHUYzC4FloczxJRwO4EOiPnG?=
 =?us-ascii?Q?xNF/i/nPwEWmj7p9Jt9K+NIeakAnzs6xzizldXwJQHOtkexh4DGLKJ9EOI9e?=
 =?us-ascii?Q?ItHqsEm+5UcxQsjCJOETeoY6Rag=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f05db44f-7c4e-4c46-8870-08df5c7f088f
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:58.4928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2268

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config files supports Include statements, which might
contain globs. If the glob fails, we now emit a diagnostic message
prior to exiting.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index a4fcff70..2589ffe2 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -764,6 +764,12 @@ err:
 	return -1;
 }
 
+static int glob_errfunc(const char *epath, int eerrno)
+{
+	syslog(LOG_ERR, "Glob error on path '%s': %s", epath, strerror(eerrno));
+	return 0;
+}
+
 static int read_translations(const char *filename, process_trans_state *state);
 
 /* Process line from translation file.
@@ -858,9 +864,20 @@ static int process_trans(char *buffer, process_trans_state *state)
 
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
-		glob_t g;
-		g.gl_offs = 0;
-		if (glob(tok, GLOB_ERR, NULL, &g) != 0) {
+		glob_t g = { 0 };
+		int rc = glob(tok, GLOB_ERR, &glob_errfunc, &g);
+		if (rc != 0) {
+			if (rc == GLOB_NOMATCH) {
+				syslog(LOG_ERR,
+				       "%s:%d Could not find included file %s",
+				       state->filename, state->lineno, tok);
+			} else if (rc == GLOB_NOSPACE) {
+				syslog(LOG_ERR,
+				       "process_trans: allocation error");
+			} else {
+				syslog(LOG_ERR, "%s:%d Error searching for %s",
+				       state->filename, state->lineno, tok);
+			}
 			globfree(&g);
 			return -1;
 		}
-- 
2.56.1.windows.2

