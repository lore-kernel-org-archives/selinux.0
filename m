Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368020;
	b=ckk+12CndDGJpCIM3r067jr6mJVConmkBGkUlsO/on4qQNrbeNJye+oEMEL/7rSuA0Ew
	 0N5zyjv6qveLjiMmJMD6hlCvk5U5NzJw6HizVtXB/5I/6vubVAO6bKO030xDpo25qZuzj
	 HHpZ7fQbZwba1+a9hR4/PsyB1jysGTPadgzWqY0NZUXVTnQ+DObxwVFCuX3IFlrmnV83p
	 7G1jFJIUA1bare0jYXxvx8X2svV6yhVbKTjYv8Jkp1rNehZbiOTrpMl8/wp3m039iQsGa
	 /dn02+Fk8HqjeCUV1IH6lvMpZwxGL2TG7blrZrV3/GbloXqxnydB3b93NAxwvlQ/5pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368020;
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
	bh=s9TmwTOG1hld1aW7VIHyaKGJdxqdvSRYfyijRSRsCkQ=;
	b=l/sI0mewR3/PGfjmKzEwRE3RGZ9JYlrSetqBMu3frQH++6qcdct5TenBu+EYt+OPSH/F
	 +fUIe97NhglTK8DnNov2nonvXpewHIwKszSa0b1s36P3nbdISXVhbQ6eS12LQyBrh4pT/
	 Iftdxh6Dk9c/KTaAwkFZfq0PZZbpyAVlGHG7bJzPMSljNQAG0w+fC3wHF0wbxSWjdhmOG
	 Hn/+KJYxH2pMboNgYMdIzOrmVNIm2bkLVkv9sGiiojjvlTBjuMsA6CezLuJ5WGVBHaQeG
	 +tqQhI6xbEwIQw1dnx048YoClRVeX8ZfWiKPi0+BAXQh2Fky4pW4G8BKsvOOMP8lOnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QOuK4f5E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.79
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0079.outbound.protection.office365.us [23.103.208.79])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AAB606A685
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AAB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=QOuK4f5E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=FjNHePhxA0Io37O27nIb6f/XAPCHhpbkNXXh0meCtS9O7Z2mwXlcZsUWwGpGWEl9/Uxx+JUp/kOV/ye/W04oEcJsH5hBJbx/eJl+RLY+MuOSuFsQbEHG57GjCwtOSu02LI/R6iPKDVs+3fMLRMhX6v4/3CusiyX2mTY5TplHXlcB5AOpMwcACTiNPDIlSUMXwCsCUlBYwlMO/N8byssWepvF5wsu5/bImz0T+eUsNyQ6l4BHSRXpJfnS5HQh1O8myYbhBsgwzMoFpumscWjnsPcoP+LSRh4NAegiivawWZMZBs+jv2AG+VYo7fV9HIgPFoodhjeH7r/vQtella2bGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s9TmwTOG1hld1aW7VIHyaKGJdxqdvSRYfyijRSRsCkQ=;
 b=iOI6Pl+TYMACWgClykaph12R5A9v29GMfFpl19MK0cKCbc7EeZrdjObUc6aS0MaRgaPFf4bshXyNWYIJMjBPyUl64ANhJoCOGvOdH4uMj4yDlhUmdKcZ3g8VAR6a7bkvYfJlGP+pDik5bHS2OOPEIAvYNumjpU0TN4fJqn1ksVJtZZmY8Kvx23i4ZfWfzBZSu6b+1PdetofxJESeQ2zrNvKi0nbV0TVp8k//xqrA44vkbSEpxCGfW2leCH6EbORGuwxX8UL3cExRq9y6Zp3veRFEw2WrEWq0PHYoj/S60PUzZbMiiEkBj6//+1eczH+ns+TOU2tyYdEcall857QkkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s9TmwTOG1hld1aW7VIHyaKGJdxqdvSRYfyijRSRsCkQ=;
 b=QOuK4f5EFNkzXSSWdz662RJNWG2HhF2iHRs5MJQNF73N3Dxd35FjntbS1txvAh03/gyKpo0KN9KbKWfXN73aNnUnKs42cBaFibffbXu3+ER64HWUQnSu1XFh5flIEZtPr8VUMg+RuD3l+f2PajnsqUD0wSsjDdfRyyGGFw0how1ZahCbsKmRyF7Hl9OBaKJyERchYY0/mSdQXusz5zi28VZPo0I1cH/Dg3opkwUPYLqp+Zk7UHGgtYsyZxjXhkyOq25UNYolAMQpPoAlGBh8mkd4BglFAqXdjzGk7cmn5jzukC3vrJ1CSNGEvP54y/1HHrcamqPdJNVGPM73Mx9goA==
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
Subject: [PATCH v2 userspace 4/5] mcstrans: Error reporting for glob failures
Date: Tue, 15 Dec 2026 15:53:16 -0500
Message-ID: <20261215205317.462-4-bsloane_git@owlcyberdefense.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN0P110CA0137.NAMP110.PROD.OUTLOOK.COM
 (2001:489a:200:1cc::8) To PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 3cfc010d-a59d-409b-10c4-08df5aed7678
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|366016|1800799024|56012099006|261009223027099003|6133799003|55112099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	hxB/Z8+Wa4vHkW3MbprcVgTD7IOmbOSkUw7Sv2NeQeHTQVHbBksfsgYNHQrLJ+33SPQwtfNuy1GtEzuz25r68JYJxRwVuijGhbF7Q4AHcercuSfTzPD5nJTNtieAsQoLEp+FH+9G28B4NRIxxuQAD1gGchWa18Hto0R2XBgfkIr+ITi4Dc3okLXaiL6FdmuKrBD6XWWOlbZzS2Sm0q6AhvKkNPv9/moE/lgFeKKEmeJ2NjJvcWngzUSxSFznb8Jrs+o7yl0aGAUbd6NFCmXTd2T8nbleTyO2VzZT15iRCsaUtqvGtVWuKMkEYf++xSzOGCd+kDTwyXpPPhoD/7UUJIKOE6olKz4ZWhSYCneW0GC6z7vopMb0fmdxKEX8AwdbTugVzP5X7kNqUqlX22Lxy+tFmShmuPC1XvmZ6pfu2PVtgt8pZZKfNzUCw7GROAwzsQipUVBrAyrorr0bIL4iuAtC+5JBMO8SDZ1RH4uAgH5vYfONroZUSAqHqFRPuEhL7ANmACAE/ecvgDXz3qupzcT0IET5+xVAlRx8oMTWZrWbAEfeITUxWllGFP1smca5Ohxeufp7IpA51fadTCIRf7Y2+CLjHKAVbvn9eCQbDTsHUxs4bzZ70LD7a77+vi3fE7XOlgsGSKGK9/qDunWB5izyE9jNxG2usaeMEk1AhelxSk4jBskYbRWtpLxpYTwQUAJme4GZ4KeG1a/iIvv7ICAZN+DnTTGcYfNszcvJLsA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(1800799024)(56012099006)(261009223027099003)(6133799003)(55112099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pc7bbCe5wpedEY0jG6+rKHklmwS9y4wXF65uHyTFOu7pQlryCOzizfLJYnZM?=
 =?us-ascii?Q?YJXZAt0ULHWcuam/nGNT2Na+dhn6KQLbjncGEoGgSi4u358slt9RRlHUQkrq?=
 =?us-ascii?Q?ou5+S2ZE8+AX7rXHN5rtsmOBHLn57Lqa5nov0IEGFIsHtwboPw8iQhlAgVoT?=
 =?us-ascii?Q?1W1KL6fjPwlhZ7Csyvr79Pu3/KMzM1PJAJZahu+CHoC10q3JEUvX+B+oGrnL?=
 =?us-ascii?Q?9TMan3cvFjERlLmVCmwJK4N6SMvkHUcRVM4jlbyy42uYI9FkaRp3Ufnm2lfy?=
 =?us-ascii?Q?K9vYj4Jd6PtIkFgH/zlSxwLthJH99L7IQGYI8vT5APe4+wTZ+e8I7//6xyrh?=
 =?us-ascii?Q?CGF1YN7RW5mRhcnApF3xorBO8MipuqVZIZ/puEPMkhVo+XjRDbNyr3zNvA8W?=
 =?us-ascii?Q?exA/K0g1BdioCyLwvhIkllKSX7vQ9yv5fzSkVZd4wh0/OwgT6cY5mBJkM9Rq?=
 =?us-ascii?Q?FTRjjbwycHx1S6SrcGg1gQcP+K4xaK+i+xJ3DjA3NNrrtY8rScIyDZQFU8YK?=
 =?us-ascii?Q?X2OuaVOfTERc6BavXRrMefZx+Tvnrk8vEtjO80xM8GcsjxuwHFEmuXpXC4dK?=
 =?us-ascii?Q?e9vBXG4YnRQ4q28+AEJ13i2GYw71P5DmpNZlT2h6D4+mnYktJo5Ebjnq1vPm?=
 =?us-ascii?Q?62oUaoZ3bA4c4Mksca19LUfqBwUDImbUqpRpHhoMBNfP2bpIkoy81WJ8l4Qi?=
 =?us-ascii?Q?sJy5CA1izYuv8GDBBWouvHKGvQ8EYStMy2ET8alOHUy0nCUkXys931rLjinW?=
 =?us-ascii?Q?DiclvVyWCv9cLQXtcJG6P71/8KK1+TUTrEGcSRWhzR25i+2MIsfbs2mwSKBK?=
 =?us-ascii?Q?7L8k2926NQr8C1nLzgcho/d+PizOptnzFUnx4HjLy/5w4cQqAi9PhOdTl2/v?=
 =?us-ascii?Q?UvL7ZTXmN4vq0Sd3CNZcdtDONMdCvRmqU8fS20YOib01pFM5mfaSdM5wum/W?=
 =?us-ascii?Q?q83XK82lPukOfsoLcAc1x2SdrRaecDGdUDkHg/E8goFVehdVqPS9Vdb0csZD?=
 =?us-ascii?Q?I2W23s/E39kImDnZ5lnMFjOUit43zZfG02UuBfGNSHovApjHFwasbyJS72cB?=
 =?us-ascii?Q?uKWUDKNSRzFqq3TUJ0z652yoXlLk443quIxh3PR56MBjuJ8UWU96lprDYQCP?=
 =?us-ascii?Q?gnDLFst3zhhOOQBo7uWY45d/XGBQEHqPS7qrfeSc8mja8phcKsgYzS/q1pf8?=
 =?us-ascii?Q?PxRkkq7vVQFFiRGpvVM94J9b6IWE2KYob5e5sMGDJUIjqxQGe2bQ9PcKKntO?=
 =?us-ascii?Q?k9KhnZ5OPEVt5Sc5J8pXhx+Udrd7kz69k2bp2L1BHdAfTxXk7sUCgn3KHBOS?=
 =?us-ascii?Q?S3VPooZDb9EfRAyy0GPY/zu3GxmAPJaFyYf/73PnH6rSd5S69wPK54HjBMp0?=
 =?us-ascii?Q?MiTHymsZm+XNhW1rxHFge+zbmpvRF1iXdM6PkrGFB7fN1JOwYTcUwV4OyGBj?=
 =?us-ascii?Q?waor859ry0G2AplrX75IKnzlc9dzfkvtDZRl9yNC6DHp8Hygnm1CLHbx7PMs?=
 =?us-ascii?Q?0rvQNdojnlB1Cg17xyxMa5jt7rRDE+AJwB5caKc/CM/FfUXBZUQJ9B0xtlHP?=
 =?us-ascii?Q?C3j7iHDqJcgnrVT7LbCl69pcXDtWejLFVy673OoA2aHIJht1ylogdf4qHbwb?=
 =?us-ascii?Q?c6VoB+jcsoyvy5funiRZdmd/i+kJPeiVgQ/7rEw+l4DQx4Tbf7bP/8lZ8REw?=
 =?us-ascii?Q?qlCGLS3gjTfe++1aNr+rrJ2tnHw=3D?=
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cfc010d-a59d-409b-10c4-08df5aed7678
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1773.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:53:25.2407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNYP110MB3075

From: Brandon Sloane <bsloane@owlcyberdefense.com>

The setrans config files supports Include statements, which might
contain globs. If the glob fails, we now emit a diagnostic message
prior to exiting.

Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
---
 mcstrans/src/mcstrans.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index d9da04ba..f4e5a175 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -764,6 +764,13 @@ err:
 	return -1;
 }
 
+static int glob_errfunc(const char *epath, int eerrno)
+{
+	syslog(LOG_ERR, "Glob errror on path '%s': %s", epath,
+	       strerror(eerrno));
+	return 0;
+}
+
 static int read_translations(const char *filename, process_trans_state *state);
 
 /* Process line from translation file.
@@ -853,9 +860,20 @@ static int process_trans(char *buffer, process_trans_state *state)
 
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

