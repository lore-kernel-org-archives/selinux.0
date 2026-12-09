Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846777;
	b=R1JZnDtHE9WryJbhUi9vPqUUrOULotymX/ruNRH1UL6FX7EmEF4D39SveAQKuHq0qZ4j
	 Mg4lmm0U33Sngfw5Zlsq1gRmi9//7QZWDXE7dh2sjOOk8lAjCajeqnqX7ZL/DA3dOEXvO
	 70tbKNwAQ2U8nLTn7PG8TJDcnxib/yaUe5hFF4jbOa/rFHBAI+wQeLwtjcJRvxAZZL5Uu
	 rmV2OuuUAyB+FcI+AJ4UO8fiKdLOnn4Cp1ATJTNkWQmVxohA7RKznGlRyD0mLkKiUUHgF
	 12emuj12m4Den/mVGi9S0pzDZoHB0bagdCh6tg319tbisL+pp9tOa99GBw3tr6u8j5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Qzr2Ba3YVr5udEd/MIyfWC+dte7/GwZ4GAFXfVVnnDc=;
	b=gqBFmGBqD1kvHLONcwEVWwKwNyxCGzxX17leINwYsN27Qd/DKqKUgjGtLDMSC8mRtSSP
	 AM35VhuvdJyahI77VVMuqjRKl/m2WVwGh1ov4MdmQ+5Ad/CR7GtV01kGaWf2gq2O8uo3s
	 aGHO0JfTrZ4USaL9wU0/ssHl9UT6JVWoTE12OqNS9wkYNzxuyh/pddCHeVInt60l5JIiA
	 K+WBU/PssD58sCNSrSaQKl33idEGpm71ZsJuy5L/ATZmHRyJoqF5oHRtQB1FJcgiGK3QN
	 XjSsUBZFmmrlczjhYBXWSuQXFjwSnOGjSVGslsLVg1XigBc2I7rT5O/TNcyHDMIh7uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b="MdPfH3/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.55
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0055.outbound.protection.office365.us [23.103.209.55])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF78F606A329
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 20:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF78F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=MdPfH3/G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=UvMLPsX3lbqSBq3JQhawAOhm9HpLpagMoNRdsVF70ilj5E4StCYwi1J6O30kmpfUUeM8jZg4LcwAnI2CkDfGmQmIaQ0v072n9K/wyu0Fx1GriWVQeu3yxKDcayzlnAfMBoWFTAjdXNWd1NqCn0Y9c8OrAUP7BdkJULM2g/FFBw0dEjgB5RleHlUbRnZsclj01gZLFnZOyffY4V7e5NdMgooajBfh8+2iF873DFpqEbk1uA5AgOUWRXY5sumRD+CH9rDg3npOS+Rb7ayWjkuh5vnpqEgXTYe2F86f/Vm5VH0LvbEjcQpMCHkt/0+1kpqgpst97/hCZnlzaqHwYg3aXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qzr2Ba3YVr5udEd/MIyfWC+dte7/GwZ4GAFXfVVnnDc=;
 b=cZ+xbjfSsC734y6o705UgciEduZ+2+nnvlylrIZYOKMUIn1a0bHLGCPkobtIRg5k9yRSWC8z4CDmVbLG7U97QZ76p8QXPcwViXAgivDAWP5pRxK/3Wpg66E7dMbqQit2QuRBx5JNKmyixiykqlhr0zIEa4nHS9neo7c+ueuGWwqlRWuXv2qjhMMkZS9RbK6hkJqFB4XUkMPT+jpY6HZC5WYbbQgtgbUIdeIdUF9I+paqfoKvZFMlqorFsFsbu05pKz6K8vYlkEtvsKoKkDPc1Qcsw6maUqWeGmxXAlIOMO+gLyYcNdvE4xWb/HodBy1WHlLQHYcxhbi450+yJCnnNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qzr2Ba3YVr5udEd/MIyfWC+dte7/GwZ4GAFXfVVnnDc=;
 b=MdPfH3/G0kPrcevjiMVF2QN10tLiTZS9Ie4BI/aZHpFyGYKr+odbqfY+Cd6wq2uIxel1U/DfqVLy9wNV2CJVhzzJiBIPfRdsAtXznicJCC9gymCJxAehDdkHAGqe17H4D4M0IQsKn2tVKkmcsYtFzw+ssEGx86o+OQKu5hBhxNaD8Jl7aoQG5HVAxrba2N/IpUwYCDlKPakf+pGjTgFfZg+OELJm9oTeKU4SFNhrLR7lxOFUe0hUEXC49+Xut/HMr45g4dhVSMYVyOZnNRpdypsWsKmpeovMMWoBK2cYC13TPNhz/mpCn1EK9iMh+9agQ/x0WRxnol2IsnIO5pd0nA==
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:195::18)
 by BN0P110MB2018.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:19d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Wed, 9 Dec
 2026 20:06:06 +0000
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40]) by SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40%5]) with mapi id 15.21.0662.017; Wed, 9 Dec 2026
 20:06:06 +0000
From: "Sloane, Brandon" <bsloane@owlcyberdefense.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, OWL Patch Submission -
 Brandon Sloane <bsloane_git@owlcyberdefense.com>
CC: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
Subject: RE: [PATCH v2] libselinux: Allow unknown permissions in permissive
 mode
Thread-Topic: [PATCH v2] libselinux: Allow unknown permissions in permissive
 mode
Thread-Index: AQHdh/3HVGODRg7fwEK2KQm4JQWjObdVD6KAgAALfmA=
Date: Wed, 9 Dec 2026 20:06:05 +0000
Message-ID:
 <SA1P110MB16615BA66DDD78A3126CCE87AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
References: <20261209165237.2178-1-bsloane_git@owlcyberdefense.com>
 <CAEjxPJ6to7jnaWZcVBRHsc7JMXgQznoVrfopQKCPtzuP920okw@mail.gmail.com>
In-Reply-To:
 <CAEjxPJ6to7jnaWZcVBRHsc7JMXgQznoVrfopQKCPtzuP920okw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1P110MB1661:EE_|BN0P110MB2018:EE_
x-ms-office365-filtering-correlation-id: dcbe36d0-838d-4699-5258-08df562fdbc1
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|41320700013|5023799004|56012099006|4143699003|261009223027099003|6133799003|22082099003|55112099003|18002099003|261022105027099003|261102123227099003|261026121527099003|10067099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 Vf+ObS0XxPIY8miDJaqD07yLFIwbPKdrvYWfkRfO0uoyZH8gQ7IzquZANPA9PnKgkFwipi9vz1G+rHs8c/G+S1mmNj3isJz2GXU2wF0PZzc9fehJtG4BQNbXsfSldCfxHEc/qH3Ctm9K4HV6R+VThvtJnV8zMMaM6ddaCsWGYCep1GGCnclMD3edl/pA9eBUOwnJtEcstJ83xJ/2TP30EyZ5TyiVzrvCQ3MaCCK/70+44r/85JeK5wneY0JbWbxo7s3cK4iPb+9ZrFOBRjTX8gTDSJROhoz/9NEebOgkKL8pi7v/xNNo6vTCQIB7hJKJl2COALWYFaRtYpmUE/Kra757f/8Tx5c2Y+18zc/3layx0eqVUdtkN7G04c46/cKNTeXlG0jZFiuRwzYrkjd6UdFtu2Wh0+F/Xm5qmJbwp9YmNuoPCnO6SbCcM2dcmMKzzF9eeN10dDZUqvzaLX39jO6j2R+VlxUB5TUGrhcUBZBb9XhAGXrz7/VknSUPRDrpj2D4OnZEu6Q4yRbq4okVHxkKFMa+98+UVWemKEyVNz7YJ56yRgaNjeC769avUnevKpLXXUgMvrjJsM+0mHbcTwItudLd6E1hFhe6PB+TiZUbeFEktQuZNswxT+9vPIt31u57pBvgVlEcqLcyF5ovKohm4G8o8u8LSrXGj2irXZd+KaJx317BkDNSoAPEVGVIiMULId2t7gT/VO1cU2WMYuDRY2mpupsJdKP1KjMwh88=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(41320700013)(5023799004)(56012099006)(4143699003)(261009223027099003)(6133799003)(22082099003)(55112099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(10067099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cVlCaWhUdXlYL3JPNHNINDJ5bEhoY3VCRlpObHd2NHNuaVpEQUFGOGIzNlox?=
 =?utf-8?B?Rkl3Y1hTbjRvdlRNMWJTRjErV2pIRnp6ZEUwbk5BRjhMNDNmcmNuYm1US1lT?=
 =?utf-8?B?RG5sTXZ5c0JTSms1YXNVOFM1T3dhbXJBYXBBbVpKcWt5R3ZTZ2R4dGV6bXJs?=
 =?utf-8?B?NDFraUs1NGM1NGkzNkFZNFRuOVcvNC8zVnhyYTBDeGhHUjVkS1lqbDh1N3kx?=
 =?utf-8?B?Z0p1QXlRTmhHTmRWNVdLVW9ROEtwMFJiZkhLM3VXMVlEZEJob1NFOGhnZUJp?=
 =?utf-8?B?MllqekVOaGIwZDhuUkdocnF5Mk1iYWhtNkFYZnFuSkEzbmlONmxFVGw3aDdQ?=
 =?utf-8?B?YzY1NEoyVDJSakZDb2laUzl2UnB4SEY3K1pDbVVUajlNOEtlN3hOc2EzQUJ6?=
 =?utf-8?B?aEFYZHN6QllWWU1mVWV2ZWp5UTRSVEJicFh0dUcydjJ2UjlRWkdiUnZvZWZs?=
 =?utf-8?B?WHJQV3BLaTNJU1VNR1FQcEdkcWtiaXNEQko2SVh3R2Q4NThuOXdFaStrZUJU?=
 =?utf-8?B?RWhjL1ErS1hMMmFHVkpVcjhiYWpIRUF3VkdVd0U3bWZLZnJKMFNXRU5iaHVB?=
 =?utf-8?B?V0N1aU5tY2xJRDVQcm9jcXRpdy9PQ0NaRFFCakg5dkViNWRXbnEzL0JHZnph?=
 =?utf-8?B?dnV2Z05aWUtRZDJZRDJMQ0JWRzN2eGRRcXNxckhVQ29aVUp3ODVYSnFPYTNL?=
 =?utf-8?B?cUIwZFNOWEwxQmdMZjIzQUR4Yk9EWndib0l5OHY0R1M3QTlhcjFRKzYwT3Q1?=
 =?utf-8?B?NXFaZ0tUeEFnb1BhWE92U2lxa0dhdnJmTElMTm8rQ0ZtZ0J4bzk1eitOd0Rl?=
 =?utf-8?B?anpOeFlNY3JDOWdOVzF6RG4xWU9nZVQxbWRFZmtmQUVvaUdrSXNIWHNkd0g2?=
 =?utf-8?B?TlhGWTBiQVhMS2pyazlCRlNJV1EvTkt3c1RKTGF4azhCNWpHMmR6a3JnTGY4?=
 =?utf-8?B?TVNrQ3Ryak5WYVhZU3RLSG51MkdLUVlIV3VmUGhDcjFQajJsZXdpT09pa3BN?=
 =?utf-8?B?STBVSWlmc3NpNzM3KzhtSWlSSURncXVaUkt1Q0xJZ01mWUVFWTM0ZEFJSDhD?=
 =?utf-8?B?UzhlVWgxdXIrSTNaV3ZWM1paZzYzbWlaSlNCK0t3T1ZQVUlaV0JNWUlTdGRX?=
 =?utf-8?B?MVZGL3paYWRWWk5XYzNWM0htT3ZnQzlOMkg3Rm0rSUdrQnVzU01waXY2SEpU?=
 =?utf-8?B?V2hOZkpkVVRpamhLM21FSm1saW9xZVM2OTdUUTdCRjVvVTZScFE1Nm9Za3FP?=
 =?utf-8?B?ZFBlTG1PcTh4RncwYWN5bE1OZXNRYWlsdDJHMmlCcnZiejlYK29FUFZ2MS90?=
 =?utf-8?B?OG5Ra0JDV3E0d1NiajhYeWFlK3JzdW5xTitCSlAyNnEyRklQdy8xWFkzdkFt?=
 =?utf-8?B?cjN2SlhDMG5icHpOT084NjVrUFpoSGRQekZtTWgydm5ocHF6b2NRV3pTaFd0?=
 =?utf-8?B?cFBlYWxmcERQNURKRmdWTTVoODZjaDNpREo0RU5QbnJPMWJuaXcwRzJTU1ZT?=
 =?utf-8?B?WktGL0pYblR5R1BBQ2dXS2IxS2k1emtBaTlDZDA4YUNobHdJVnhjWFVVdHhM?=
 =?utf-8?B?UExldUZtc1dlQXI0YWFtQjRWYldaVjZtZFNtZ2trakxDd3dNQ2s0aVlLZ1JY?=
 =?utf-8?B?K09uWFFDQjhETi96bkhmcU5sSktzcWx0R3c3NWFRenBtUEhGUXEyTTFKbnFX?=
 =?utf-8?B?RzU1ZG9FNXpqN2RKM2R4eCtMUFgzdG5takFoK080ekdFY05MTFdydWYyTnpF?=
 =?utf-8?B?YWdXam1zS2FoQmMxNUZOaG81cnpyOG9mK2NnWGpRdW8velFWZkR5OGluUUtZ?=
 =?utf-8?B?blNmRkdYY0lxUzhtVlFjL0xGaS9pSm84VG1XNzBtQ1k2THg4VGJVRkV3d3hQ?=
 =?utf-8?B?N0FyeDNvdTcyUGJKRVp6VE5MYVcvenYvVGZOakNNdXpSR0pZSDBQYXNpZjJQ?=
 =?utf-8?B?NlBoQm9zaTROSElqM0hzNVVDK0dRZW1mcWtYeHlKYjNwQmJOVmdXMytyVTI0?=
 =?utf-8?B?K2pML2o0dTRSdU5TSXNpQllYQ2lZLzBLcWJBYzcyMSt0RlBXWWUxc21ZdUh5?=
 =?utf-8?B?cXlucFJ5MDkremlQZW1PUFdLZnFvZ2ZLalkvU2tXTG5DNmZhSDBxR2xWSWJY?=
 =?utf-8?B?VVZGa0JQQWFZNDIvSDF2TTBJd25OT2lIZnpiaXhVczNqOTRyclovZ3ZQRk5W?=
 =?utf-8?B?R1doNVNuZFJKMVZ4cXc4UDJnaUtqNFIzVFJZYmZwaThtTVJxNmNUZTZhMVpx?=
 =?utf-8?B?NU0zRm9ZT0FRYVFoVVhvRHJwQURBPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: owlcyberdefense.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: dcbe36d0-838d-4699-5258-08df562fdbc1
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 20:06:05.9912
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P110MB2018

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogU3RlcGhlbiBTbWFsbGV5
IDxzdGVwaGVuLnNtYWxsZXkud29ya0BnbWFpbC5jb20+DQo+IFNlbnQ6IFdlZG5lc2RheSwgRGVj
ZW1iZXIgOSwgMjAyNiAyOjAyIFBNDQo+IFRvOiBPV0wgUGF0Y2ggU3VibWlzc2lvbiAtIEJyYW5k
b24gU2xvYW5lDQo+IDxic2xvYW5lX2dpdEBvd2xjeWJlcmRlZmVuc2UuY29tPg0KPiBDYzogc2Vs
aW51eEB2Z2VyLmtlcm5lbC5vcmc7IFNsb2FuZSwgQnJhbmRvbg0KPiA8YnNsb2FuZUBvd2xjeWJl
cmRlZmVuc2UuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBsaWJzZWxpbnV4OiBBbGxv
dyB1bmtub3duIHBlcm1pc3Npb25zIGluIHBlcm1pc3NpdmUNCj4gbW9kZQ0KPiANCj4gT24gV2Vk
LCBEZWMgOSwgMjAyNiBhdCAxMjowMOKAr1BNIDxic2xvYW5lX2dpdEBvd2xjeWJlcmRlZmVuc2Uu
Y29tPg0KPiB3cm90ZToNCj4gPg0KPiA+IEZyb206IEJyYW5kb24gU2xvYW5lIDxic2xvYW5lQG93
bGN5YmVyZGVmZW5zZS5jb20+DQo+ID4NCj4gPiBJbiBzZWxpbnV4X2NoZWNrX2FjY2Vzcywgd2Ug
Zmlyc3QgY2hlY2sgc2VjdXJpdHlfZGVueV91bmtub3duLCBhbmQNCj4gPiBhbGxvdyB1bmtub3du
IHBlcm1pc3Npb25zIGlmIHRoYXQgaXMgbm90IHNldC4gSWYgdGhlIHBlcm1pc3Npb24gaXMNCj4g
PiBrbm93biwgd2UgcHJvY2VlZCB0byBpbnZva2UgYXZjX2hhc19wZXJtLCB3aGljaCBoYW5kbGVz
IHBlcm1pc3NpdmUNCj4gbW9kZS4NCj4gPg0KPiA+IFRoZSBhYm92ZSBsZWF2ZXMgYSBnYXAgd2hl
biBzZWN1cml0eV9kZW55X3Vua25vd24gaXMgc2V0IGFuZCB0aGUNCj4gPiBzeXN0ZW0gaXMgaW4g
cGVybWlzc2l2ZSBtb2RlLiBVbmRlciBzdWNoIGEgY29uZmlndXJhdGlvbiwNCj4gPiBzZWxpbnV4
X2NoZWNrX2FjY2VzcyB3b3VsZCBmYWlsIG9uIHVua25vd24gcGVybWlzc2lvbnMgcHJpb3IgdG8N
Cj4gPiBpbnZva2luZyBhdmNfaGFzX3Blcm0uIFRoaXMgY29tbWl0IHVwZGF0ZXMgdGhhdCBiZWhh
dmlvdXIgc28gdGhhdA0KPiA+IHNlbGludXhfY2hlY2tfYWNjZXNzIHRyZWF0cyBzZWN1cml0eV9k
ZW55X3Vua25vd24gYXMgdW5zZXQgd2hlbiBpbg0KPiBwZXJtaXNzaXZlIG1vZGUuDQo+ID4NCj4g
PiBUaGlzIG5ldyBiZWhhdmlvdXIgaXMgY29uc2lzdGVudCB3aXRoIHRoZSBMaW51eCBrZXJuZWwn
cyBiZWhhdmlvdXIsDQo+ID4gd2hpY2ggYWxsb3dzIGFjY2VzcyBpbiBwZXJtaXNzaXZlIG1vZGUg
Zm9yIHVua25vd24gcGVybWlzc2lvbnMsIGV2ZW4NCj4gPiB3aGVuIGRlbnlfdW5rbm93biBpcyBz
ZXQuDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBCcmFuZG9uIFNsb2FuZSA8YnNsb2FuZUBvd2xj
eWJlcmRlZmVuc2UuY29tPg0KPiANCj4gVW5mb3J0dW5hdGVseSwgdGhpcyBjb2xsaWRlZCB3aXRo
IGEgcGF0Y2ggdGhhdCB3YXMganVzdCBtZXJnZWQgc28geW91IHdpbGwgbmVlZA0KPiB0byByZS1i
YXNlLCBidXQgc2VlIHRoZSBmZWVkYmFjayBiZWxvdy4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2xp
YnNlbGludXgvc3JjL2NoZWNrQWNjZXNzLmMNCj4gPiBiL2xpYnNlbGludXgvc3JjL2NoZWNrQWNj
ZXNzLmMgaW5kZXggM2NkZDI0MTMuLjk4OTRhMTkzIDEwMDY0NA0KPiA+IC0tLSBhL2xpYnNlbGlu
dXgvc3JjL2NoZWNrQWNjZXNzLmMNCj4gPiArKysgYi9saWJzZWxpbnV4L3NyYy9jaGVja0FjY2Vz
cy5jDQo+ID4gQEAgLTEsOSArMSwxMSBAQA0KPiA+ICAvKi0qLSBNb2RlOiBDOyBjLWJhc2ljLW9m
ZnNldDogODsgaW5kZW50LXRhYnMtbW9kZTogbmlsIC0qLSovDQo+ID4gI2luY2x1ZGUgPHVuaXN0
ZC5oPiAgI2luY2x1ZGUgPHN5cy90eXBlcy5oPg0KPiA+ICsjaW5jbHVkZSA8c3RkYm9vbC5oPg0K
PiA+ICAjaW5jbHVkZSA8c3RkbGliLmg+DQo+ID4gICNpbmNsdWRlIDxlcnJuby5oPg0KPiA+ICAj
aW5jbHVkZSAic2VsaW51eF9pbnRlcm5hbC5oIg0KPiA+ICsjaW5jbHVkZSAiYXZjX2ludGVybmFs
LmgiDQo+IA0KPiBUaGlzIGlzIGFscmVhZHkgaW5jbHVkZWQgdHdvIGxpbmVzIGxhdGVyLg0KPiAN
Cj4gPiAgI2luY2x1ZGUgPHNlbGludXgvYXZjLmg+DQo+ID4gICNpbmNsdWRlICJhdmNfaW50ZXJu
YWwuaCINCj4gPg0KPiA+IEBAIC00NywxMSArNTAsMTMgQEAgaW50IHNlbGludXhfY2hlY2tfYWNj
ZXNzKGNvbnN0IGNoYXIgKnNjb24sIGNvbnN0DQo+ID4gY2hhciAqdGNvbiwgY29uc3QgY2hhciAq
Y2xhc3MsDQo+ID4NCj4gPiAgICAgICAgICh2b2lkKXNlbGludXhfc3RhdHVzX3VwZGF0ZWQoKTsN
Cj4gPg0KPiA+ICsgICAgICAgYWxsb3dfdW5rbm93biA9ICFzZWxpbnV4X3N0YXR1c19kZW55X3Vu
a25vd24oKSB8fA0KPiA+ICsgIWF2Y19lbmZvcmNpbmc7DQo+ID4gKw0KPiANCj4gc2VsaW51eF9z
dGF0dXNfZGVueV91bmtub3duKCkgY2FsbHMgc2VjdXJpdHlfZGVueV91bmtub3duKCkgb24gdGhl
DQo+IGZhbGxiYWNrIHBhdGggKGlmIHdlIGZhaWwgdG8gbWFwIHRoZSBzZWxpbnV4IHN0YXR1cyBw
YWdlKSwgc28gdGhhdCB3b3VsZCBpbXBvc2UNCj4gdGhlIGNvc3Qgb24gZXZlcnkgc2VsaW51eF9j
aGVja19hY2Nlc3MoKSBjYWxsLiBCZXR0ZXIgdG8gZGVmZXIgaXQgdW50aWwgd2Uga25vdw0KPiB3
ZSBuZWVkIGl0LiBOb3RlIHRoYXQgc2VjdXJpdHlfZGVueV91bmtub3duKCkgY2FuIGFsc28gZmFp
bCBpZiB3ZSBoaXQgdGhlIGZkDQo+IGxpbWl0LCBhbmQgYXZjX2VuZm9yY2luZyBtaWdodCBub3Qg
aGF2ZSBiZWVuIHVwZGF0ZWQgeWV0IHNpbmNlIHRoZSBmaXJzdA0KPiBzZWxpbnV4X3N0YXR1c191
cGRhdGVkKCkgYWRvcHRzIHRoZSBjdXJyZW50IHNlcXVlbmNlIG51bWJlciB3aXRob3V0DQo+IHBy
b2Nlc3NpbmcgdGhlIGNoYW5nZS4gQ29uc2lkZXIgaW5zdGVhZCBjb21wdXRpbmcgaXQgb24gdGhl
IGVycm9yIHBhdGhzIHdpdGgNCj4gc29tZXRoaW5nIGxpa2U6DQo+ICAgICAgIGFsbG93X3Vua25v
d24gPSBzZWN1cml0eV9kZW55X3Vua25vd24oKSA9PSAwIHx8DQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgKGF2Y19zZXRlbmZvcmNlID8gIWF2Y19lbmZvcmNpbmcgOg0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2VsaW51eF9zdGF0dXNfZ2V0ZW5m
b3JjZSgpID09IDApPw0KPiANCj4gPiAgICAgICAgIHNjbGFzcyA9IHN0cmluZ190b19zZWN1cml0
eV9jbGFzcyhjbGFzcyk7DQo+ID4gICAgICAgICBpZiAoc2NsYXNzID09IDApIHsNCj4gPiAgICAg
ICAgICAgICAgICAgcmMgPSBlcnJubzsNCj4gPiAgICAgICAgICAgICAgICAgYXZjX2xvZyhTRUxJ
TlVYX0VSUk9SLCAiVW5rbm93biBjbGFzcyAlcyIsIGNsYXNzKTsNCj4gPiAtICAgICAgICAgICAg
ICAgaWYgKHNlY3VyaXR5X2RlbnlfdW5rbm93bigpID09IDApDQo+ID4gKyAgICAgICAgICAgICAg
IGlmIChhbGxvd191bmtub3duKQ0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAw
Ow0KPiANCj4gVGhpcyBjaGFuZ2VzIGJlaGF2aW9yIGluIHRoZSBjYXNlIHdoZXJlIHRoZSBsb29r
dXAgZmFpbHMgZHVlIHRvIGhpdHRpbmcgdGhlIGZkDQo+IGxpbWl0IHJhdGhlciB0aGFuIGJlaW5n
IHVua25vd247IGJlZm9yZSwgdGhlDQo+IHNlY3VyaXR5X2RlbnlfdW5rbm93bigpIGNhbGwgd291
bGQgdGhlbiBmYWlsIGZvciB0aGUgc2FtZSByZWFzb24gYW5kIHdlJ2QNCj4gcmV0dXJuIGFuIGVy
cm9yIHJhdGhlciB0aGFuIGFsbG93aW5nIGl0IGJsaW5kbHkuIEJldHRlciB0byBsZWF2ZSB0aGUN
Cj4gc2VjdXJpdHlfZGVueV91bmtub3duKCkgY2hlY2sgaGVyZSBhdCBsZWFzdCB1bnRpbCB3ZSBy
ZXNvbHZlIHRoYXQgbW9yZQ0KPiBicm9hZGx5OyB3ZSBkb24ndCBuZWVkIHRvIG9wdGltaXplIHRo
aXMgY29kZSBwYXRoLg0KPiANCg0KTGVhdmluZyB0aGlzIGFzIGp1c3Qgc2VjdXJpdHlfZGVueV91
bmtub3duKCkgbGVhdmUgYmVoaW5kIHRoZSBvcmlnaW5hbCBpc3N1ZSB0aGF0IHBlcm1pc3NpdmUg
bW9kZSBpcyBub3QgcmVzcGVjdGVkLiBXaGF0IGlmIHdlIHdlcmUgdG8gZG8gc29tZXRoaW5nIGxp
a2U6DQoNCnN0YXRpYyBpbnQgZGVueV91bmtub3duX3dpdGhfcGVybWlzc2l2ZSh2b2lkKQ0Kew0K
CWludCByYyA9IHNlY3VyaXR5X2RlbnlfdW5rbm93bigpOw0KCWlmIChyYyA8PSAwKQ0KCQlyZXR1
cm4gcmM7DQoJaWYgKGF2Y19zZXRlbmZvcmNlKQ0KCQlyZXR1cm4gYXZjX2VuZm9yY2luZzsNCgly
ZXR1cm4gc2VsaW51eF9zdGF0dXNfZ2V0ZW5mb3JjZSgpOw0KfQ0KDQpUaGVuIGludm9rZSB0aGlz
IGluc3RlYWQgb2Ygc2VjdXJpdHlfZGVueV91bmtub3duKCkuIEkgdGhpbmsgdGhpcyBwcmVzZXJ2
ZXMgdGhlIG9yaWdpbmFsIGJlaGF2aW9yIGluIHRoZSBjYXNlIG9mIGVycm9ycy4NCg0KTG9va2lu
ZyBhdCB0aGUgc3Vycm91bmRpbmcgY29kZSB0aG91Z2gsIGl0IGxvb2tzIGxpa2UgZXhpc3Rpbmcg
YmVoYXZpb3VyIHdvdWxkIGJlIHRvIG92ZXJ3cml0ZSBhbnkgY2hhbmdlIHNlY3VyaXR5X2VueV91
bmtub3duKCkgd3JvdGUgdG8gZXJybm8sIHNvIHRoZSBjYXNlIHdoZXJlIGRlbnlfdW5rbm93biBh
bmQgZW5mb3JjaW5nIGlzIHNldCB3b3VsZCBiZSBpbmRpc3Rpbmd1aXNoYWJsZSBmcm9tIHRoZSBj
YXNlIHdoZXJlIHRoZXJlIHdhcyBhbiBlcnJvciBsb29raW5nIHVwIG9uZSBvZiB0aGVtLiBUaGF0
IGlzIHRoZSBleGlzdGluZyBiZWhhdmlvdXIsIGJ1dCBJJ20gbm90IHN1cmUgaXQgaXMgd2hhdCB3
ZSB3YW50Lg0KDQo+ID4gQEAgLTYyLDcgKzY3LDcgQEAgaW50IHNlbGludXhfY2hlY2tfYWNjZXNz
KGNvbnN0IGNoYXIgKnNjb24sIGNvbnN0IGNoYXINCj4gKnRjb24sIGNvbnN0IGNoYXIgKmNsYXNz
LA0KPiA+ICAgICAgICAgICAgICAgICByYyA9IGVycm5vOw0KPiA+ICAgICAgICAgICAgICAgICBh
dmNfbG9nKFNFTElOVVhfRVJST1IsICJVbmtub3duIHBlcm1pc3Npb24gJXMgZm9yIGNsYXNzICVz
IiwNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICBwZXJtLCBjbGFzcyk7DQo+ID4gLSAgICAg
ICAgICAgICAgIGlmIChzZWN1cml0eV9kZW55X3Vua25vd24oKSA9PSAwKQ0KPiA+ICsgICAgICAg
ICAgICAgICBpZiAoYWxsb3dfdW5rbm93bikNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICBy
ZXR1cm4gMDsNCj4gDQo+IFNhbWUgY29uY2VybiBoZXJlLg0K
