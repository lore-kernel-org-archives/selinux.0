Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002871;
	b=X1+VDAOGd7SThpdmBH5yIYxS7iWUT/V17K2xHIOru2lJtiYKIzGdLfJorxvHYVFHR+2j
	 JSGyk8EztzKWWrob9V8c66N5e7Zo8cfy2aR6m97nlrjJjQA/7L9PBD5+YmMR13BhZzy/N
	 UIssDnUh4+DISSgH3H9V8PjgsIMiWFYpoEdTX5m4mSv4nziIIw9QUD19ez6ZPxgKVCGzS
	 5cEtzMuhoi+ZcUEhtBYPqfxZKCYr4hPtAylukDpyYdKE1IPhZNwoxeq+qcRw3CQBlyqx8
	 WswRRJCgjVU1oOjkj5ndJyRBnOR+loW5oowgamJG5NsRlqFDfltC4sE3zvWQeaN9VJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002871;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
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
	bh=lz3zThLorfWxYqJfJRYuUcdRnWqp6J3RdsX66AvtxgI=;
	b=FnKHbLQoonekI2wHO7NJXm0oOJV/y0ddPKQN974ckes6HnreeCw7GZDqc/ULvyu1ETGO
	 /JE6etpvi+Tzcy3mgNvAZ/vAvOqDzjP8RN4/GvJfga4uK5Lxap7u4DpW1xIPOvmDEchEE
	 0ufxHHtmludJ4YX00ulwgXjROmGssrxadChpw9HfJ2SlwaOoIR68Dwy+2qziAQhcEnie9
	 eJSTjpg/E6k5V6tHp//0Uo6Gb+uWHfyzdbdw5+6RjXCobs+rnswzao3W2r/J/Fo2k6Smh
	 0M3+W/+c2D2G23g4NfTFDCQA+rPH9ntShvPmqfpCbbLdAnX+Cp24SmGK1aHLF77H+jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=ffh9rS+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.66
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0066.outbound.protection.office365.us [23.103.209.66])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3C6606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=ffh9rS+r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=YO+XeWvUoBD+i90yeobDY/b/mUKq8x0ldxVAeLE9l4yP/yP26cY+qryDiNEEPJeuOMJ/NY+WpFb/sWapkRUTeIVnoAEUbbxTz1vGOXA9C2QedV5VNYB8nJ913NOWlj6X53ZZqHFB2ofOtz1/MNyk63gIqoXNJ9sST3myfaJqgNsS3S4wr36BykgdpvRT7/iC+9Akjs4g9Z8VH9Lg5H3P7Kp+0ovIcT/2VoKMFiyVNk6PmhHnXIW0e0WTJrfUkK2XPwIZ+EgNpn/WTqVdKRjZr437sBk82woonL9gN8xkVZ16Gx3tWOBpY6BOa1/GjAvzA5VLchI/P6LmXURV4I/PDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lz3zThLorfWxYqJfJRYuUcdRnWqp6J3RdsX66AvtxgI=;
 b=YRK7hhpHIniPNiTM1iLIkGKboNo/R8j/AwwshhSDZRB+UpsJIcJBXpAiSl0LlpS8DNmmSRUj2iBtJwY+dkjk8e4GYeBvdx7w5pibAW4cb7M9lBkYqthWPPYXdRo9+rYU9QcWbS9Qhmua15NtgUV6mrLQn3LIukgEI4BvzsykcfgZEcxvC4O7TZ4neVHuBPGC++tbBM+S+2E3Pvq7S9WceJ/WHwrNu70CDUZpgsRDfivOLieAkPhwrlIQAPbXSUtoEc+ruyqq9+3vVnepLXpTNCwsN1uG99NwKTXMI+dojznFDDwB3S8zPfZgIyJQoashLse3UOsfzFvAfKeqkIjwlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lz3zThLorfWxYqJfJRYuUcdRnWqp6J3RdsX66AvtxgI=;
 b=ffh9rS+rkSNsobpC8t2e9ebYvSHlyUEzhVS12D61M3+0ELLqx1iMvalYb0jLOdnK7krGGpX27sIEY9GbcWEONAU+Th7fV8/vMIAHcVwC8u9g3WAlQocYjYixzMAJieXl/2y6ftzi5NR4g3hFxoA+mROp6aCaSAGGtBlNcDZYW27iXV0n72lFRtFqxus0ByUaL+hBooSX1mSipFVQEcEXHZJoVTXSPP0Sarb5gw5lHsjsL0KFmP8K57sx3dGNsUQa/6aEbu85bY4n3xnAHRUMu4Bffrq4FduzoxALNA2etU0HyPWpVd6HFUcBrfqUAEwZ+TM+G9/nOAyHGHERjHUAig==
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:195::18)
 by PH3P110MB2294.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1af::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 11 Dec
 2026 15:27:42 +0000
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40]) by SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40%5]) with mapi id 15.21.0662.017; Fri, 11 Dec 2026
 15:27:42 +0000
From: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, OWL Patch Submission -
 Brandon Sloane <bsloane_git@owlcyberdefense.com>
CC: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "Sloane, Brandon"
	<bsloane@owlcyberdefense.com>
Subject: RE: [PATCH v3] libselinux: Allow unknown permissions in permissive
 mode
Thread-Topic: [PATCH v3] libselinux: Allow unknown permissions in permissive
 mode
Thread-Index: AQHdiMRJdUJgNWJOYUSfANSDN2TK9rdX79mAgAAG8GA=
Date: Fri, 11 Dec 2026 15:27:42 +0000
Message-ID:
 <SA1P110MB1661D012DBCD603544F02FA2AC53A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
References: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
 <CAEjxPJ74hDiTBkAfUfOrS3Qkez5MdVt8WsR8oxNr1=mNf=9obA@mail.gmail.com>
In-Reply-To:
 <CAEjxPJ74hDiTBkAfUfOrS3Qkez5MdVt8WsR8oxNr1=mNf=9obA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1P110MB1661:EE_|PH3P110MB2294:EE_
x-ms-office365-filtering-correlation-id: e9135668-5188-4fb6-d07e-08df579b4c70
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|41320700013|10070799003|1800799024|23010399003|5023799004|56012099006|4143699003|261009223027099003|6133799003|18002099003|55112099003|22082099003|18092099006|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|10067099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 VveRul8My4xlQ0mqJXBZ89YO53jIs8XpllPESZ/9p+SJPaH4nE3FPRrd9KFLlOVXQJRLDJMOT6zXI9myAQdP5l+c5vRfDDJ6uqjqwsey4vNNDi7gzYOCHYLyBbJkZRl/dIHSnPTFhpTayOakq8Ns50PVhG+XtRZz6XmIZWObwkwSi4SKUssdDDNKc5umQIRedoX1AL7VL2PWDLy3EVrXLr8Q+dwAYFW7DVBzQ6BOXY10QVeRpjjK3Am39g5PuJU54cgQ0FWQNYhbkXo0X2xLcgUG9qDereIRNET/P/o4Tw0h++6qj/mgbSbxT2SDaoicOFT6rYSwfpDEgVDC3H87yYRY+z5vysi9IsblilhRu4l8MeJe1JmozBR8fZn0y+d9CbU2u6pNGMCOFHvOht/ttTtZoEdSBanLfFW2Oodr2G4FvOX+6XQflWm10L2o+AlsCoKjP9N5fHPacYXWDlESlkJrNy5pRklHNradftaw3+8pB5dOQsoAfY5B9K8hDzBR4PgwJL5Y5es3GY8dWjjgO4dHm00AXDW100lQgYes9uxxH3yTnXzNDoHE3vNx6bso+1/Wy6LYotv0rF3YmmkruO5z4UhKIumOxke8edaD0iBdR74JVJ1JYS3F9pDkJrjrkYiCZd3d6a4njPQILmHBGdBumtNmiWoBLbOMIJIiwqDhPgX/NpPR53gpNtZFcqzrR5L3g8N/NrazsOvaIdh4P8lgHhbsIpsacdOl3tqxeiE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(41320700013)(10070799003)(1800799024)(23010399003)(5023799004)(56012099006)(4143699003)(261009223027099003)(6133799003)(18002099003)(55112099003)(22082099003)(18092099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003)(261022075727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K1cxZDlUNFoyM2NFeTYxdUxyN2JjWkJlbExubTZhTHpKUEhvUmpPaVdic1BM?=
 =?utf-8?B?QTRYbndIWmxoRXByUmQ2cXFDQTY0clV1VW1yckZCTjUweTJkNkdEYWVaSmFK?=
 =?utf-8?B?NHJnR245bFNlbi92U1A3L0svb2dtUUxHc3M3ZHZRUy9FY3dJcnJxN1hta2ti?=
 =?utf-8?B?WkEzcWFjSVVyMEkvelBycWc2MjQ2NUlQWEFSMjVkS2FhaU5JWnVZL21MWmhz?=
 =?utf-8?B?QlAzN1lCdHFJQ3loSVlDT0x4RE93WUFESk1FWE1aQS8rTUZ1RVd1Smgxa042?=
 =?utf-8?B?ODA2THdpbytKMnpGUGQ2QVpjZm9wV2pxU3F2K0FLUnFaN3pCVkViN1RLL1lS?=
 =?utf-8?B?bTVlUEVHdDllSk9xZXdvTk5NVWhIT3FvMUlpQnhpcHBodWVJMkh1Y3VxZ1dT?=
 =?utf-8?B?V2hFWWtSY0ZZSVZjWkkrWG82b0tOaDV3a2JZWVIvZzBqOFNyMFFhZTYrNGwy?=
 =?utf-8?B?dnZ1R0dhZVZPRU5HWnYyMnZlMmdubWhHRmJuTU81YUQzY3k3VGxQQUI4ai9a?=
 =?utf-8?B?OElDTzRjZHpteDZRZ3JzS3FHZ1ArRXBQZUxtNWhLcFBJb0dhbzNhT2JjVXdq?=
 =?utf-8?B?R3kySSt5NFBUYmZZVk43YXA3K0d1Sk5GVU1Za3hES2VQdS9nRHZaZS9kSWJJ?=
 =?utf-8?B?WmVwZkN0THgxK1BiK2ZIZ1JMSFpNWEJ1SEx5SGltVTMrODVRZjdWODVTajl0?=
 =?utf-8?B?SG00T3hiMkxWcWlnQmJjUzZERk9oK1gwbTFxMXBJTVJreklsU2k4RDA4dVll?=
 =?utf-8?B?a1MwdUhPMFBNZTd5emttRzZoRVZSRGZwRzFlU29kV2R3NUNjOWU2UW9vYklC?=
 =?utf-8?B?OVNWR2FsRnJrMTdrTElNNlpnK3lUZ1JUdnNqc0tMTFJENmhySFpJcUVBRnYv?=
 =?utf-8?B?V3ltUkV0OHUwSVNrWElaaDhzb1AzNUY2R3FwU2hINHdBWmlpVVlPd01LZ0pQ?=
 =?utf-8?B?cW9vRjVJendWNjNmUVZGMTJuLy9IUTVrcVZ4Mi9XQlhMZUYyM1M0aXpqcWNh?=
 =?utf-8?B?WmR2Rk1aL1J3cGpSRTByYUFtWGFqanlvNS9wY0JTdE0zVTFiTUlOOXBOZ3ZV?=
 =?utf-8?B?ang0alovV0dxSTRCL0Vxd3dMeldEOUpJZWJzVW9lYnhITXpmbUFlN0UwYzFR?=
 =?utf-8?B?aVR6YVBjUlAvcHJtS1BSZUxUTkdqeElyWTNESGR5NWxCOXFyTXpzK0UwRU14?=
 =?utf-8?B?K1g1clVDNk1Zb0tIeUF6Y1FzRjhncjdQY1hNTVhnV0VEUldJNENIREJOMzU1?=
 =?utf-8?B?T1MrU3FMVWdUa2xCVzRHTEZ6dXI0dmJsdkRnS0RwMy9FeldXUmhOdVF0dHlj?=
 =?utf-8?B?aVdaVmRUeU5wSVJGTDg0UEt0NHdDaU1KRVdrR3ZGaVh3K0hQcmczcmpvK1ZU?=
 =?utf-8?B?UnlGbHY2cmNMYkJmbys4K2Rqam51cVdxaGl0UndJQnFDSnkvdEhzb1NEL3Y1?=
 =?utf-8?B?clZ0UXJRd1hvdVRhQzJUZkg1YThhQWZJUTdBaE5ZakZObTU5ZktUL1hxdlpv?=
 =?utf-8?B?K0JWVnFuUm94bkc4L0pBUkdYa1hXK2NxTXZCajExWnJtSWU5NXdLLzNmdGJT?=
 =?utf-8?B?bkFGdWtDYVQwb0tyVWFVaGJhczNXYWlQcnA1Y3M3dHFTZTRneG5FRkROZXJu?=
 =?utf-8?B?RTRzTXh4cnlPNTU5VDJTajY5emgyR2tPNmY3aGVrK0FiT1paZ25mZlB2TjZG?=
 =?utf-8?B?ZXNQWSsrdjVOYlFZSm0ySUREZFFQMHdmRTRIWXlMYmxFaGptVmE1b1F1K1V3?=
 =?utf-8?B?ZHl0clpIaDlXM3IvQmFPUGdYMm41MU01SzVEdllQd2NaV3Fzcmd1SlBFQTJl?=
 =?utf-8?B?eWZ1WU82TWxwQ011Q2NxWEgzaFFaUklSK3BYZlJaeGhyQSsxSkR4Y2xJQVBB?=
 =?utf-8?B?dWp1Qnk3a1ZCbEZiOWxnd0QvR2VCMVd5b3Z6TDhrZklkTlBxb29iblBxRk4y?=
 =?utf-8?B?VWExdTlSRjBLUG04LzZLb2VoREZEVjk5SmwrSm16cWIweFA0aUNXT2xqL1h6?=
 =?utf-8?B?N0xpSzdrdFd1dU5rbFF0QW5ONXdqVlZvQWJDWkZVUDR4d3lnTXlNSE5tazdS?=
 =?utf-8?B?cE14SFNiUDAvbHhYYllUbnJkSzM1L05UTXQxbWNVcW05VjdwNWVIU0VaWGZW?=
 =?utf-8?B?aXQ1K0xDWWYxZlJnVE0wWjMrNGxFK1RCeDVNcDFvOEExSmk3S0hLMXppUC9p?=
 =?utf-8?B?eXNWR2xLMEVERHd2U2V2T0E4RXA5K01ueTlBbGZFR2tPajVjK0FVaWlPVTFr?=
 =?utf-8?B?czA5U2ZjUnNFaUZCdlU5WDRMMmpYZkpXUnhLZi9HMUw3Q0xPOWFWN0VHdG1U?=
 =?utf-8?B?ZFM4VGh1TWpEVGRnUTRSV3g2eHlMSDN0bURQNzBNM3MrOWN2b3IvQT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e9135668-5188-4fb6-d07e-08df579b4c70
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:27:42.3286
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2294

WW91IGNhbiBhcHBseSB0aGF0IG9uIHRvcCBvZiBtaW5lLg0KDQpUaGFua3MuDQoNCj4gLS0tLS1P
cmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogU3RlcGhlbiBTbWFsbGV5IDxzdGVwaGVuLnNt
YWxsZXkud29ya0BnbWFpbC5jb20+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgMTEsIDIwMjYg
MTA6MDMgQU0NCj4gVG86IE9XTCBQYXRjaCBTdWJtaXNzaW9uIC0gQnJhbmRvbiBTbG9hbmUNCj4g
PGJzbG9hbmVfZ2l0QG93bGN5YmVyZGVmZW5zZS5jb20+DQo+IENjOiBzZWxpbnV4QHZnZXIua2Vy
bmVsLm9yZzsgU2xvYW5lLCBCcmFuZG9uDQo+IDxic2xvYW5lQG93bGN5YmVyZGVmZW5zZS5jb20+
DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjNdIGxpYnNlbGludXg6IEFsbG93IHVua25vd24gcGVy
bWlzc2lvbnMgaW4gcGVybWlzc2l2ZQ0KPiBtb2RlDQo+IA0KPiBPbiBUaHUsIERlYyAxMCwgMjAy
NiBhdCAxMTozNuKAr0FNIDxic2xvYW5lX2dpdEBvd2xjeWJlcmRlZmVuc2UuY29tPg0KPiB3cm90
ZToNCj4gPg0KPiA+IEZyb206IEJyYW5kb24gU2xvYW5lIDxic2xvYW5lQG93bGN5YmVyZGVmZW5z
ZS5jb20+DQo+ID4NCj4gPiBJbiBzZWxpbnV4X2NoZWNrX2FjY2Vzcywgd2UgZmlyc3QgY2hlY2sg
c2VjdXJpdHlfZGVueV91bmtub3duLCBhbmQNCj4gPiBhbGxvdyB1bmtub3duIHBlcm1pc3Npb25z
IGlmIHRoYXQgaXMgbm90IHNldC4gSWYgdGhlIHBlcm1pc3Npb24gaXMNCj4gPiBrbm93biwgd2Ug
cHJvY2VlZCB0byBpbnZva2UgYXZjX2hhc19wZXJtLCB3aGljaCBoYW5kbGVzIHBlcm1pc3NpdmUN
Cj4gbW9kZS4NCj4gPg0KPiA+IFRoZSBhYm92ZSBsZWF2ZXMgYSBnYXAgd2hlbiBzZWN1cml0eV9k
ZW55X3Vua25vd24gaXMgc2V0IGFuZCB0aGUNCj4gPiBzeXN0ZW0gaXMgaW4gcGVybWlzc2l2ZSBt
b2RlLiBVbmRlciBzdWNoIGEgY29uZmlndXJhdGlvbiwNCj4gPiBzZWxpbnV4X2NoZWNrX2FjY2Vz
cyB3b3VsZCBmYWlsIG9uIHVua25vd24gcGVybWlzc2lvbnMgcHJpb3IgdG8NCj4gPiBpbnZva2lu
ZyBhdmNfaGFzX3Blcm0uIFRoaXMgY29tbWl0IHVwZGF0ZXMgdGhhdCBiZWhhdmlvdXIgc28gdGhh
dA0KPiA+IHNlbGludXhfY2hlY2tfYWNjZXNzIHRyZWF0cyBzZWN1cml0eV9kZW55X3Vua25vd24g
YXMgdW5zZXQgd2hlbiBpbg0KPiBwZXJtaXNzaXZlIG1vZGUuDQo+ID4NCj4gPiBUaGlzIG5ldyBi
ZWhhdmlvdXIgaXMgY29uc2lzdGVudCB3aXRoIHRoZSBMaW51eCBrZXJuZWwncyBiZWhhdmlvdXIs
DQo+ID4gd2hpY2ggYWxsb3dzIGFjY2VzcyBpbiBwZXJtaXNzaXZlIG1vZGUgZm9yIHVua25vd24g
cGVybWlzc2lvbnMsIGV2ZW4NCj4gPiB3aGVuIGRlbnlfdW5rbm93biBpcyBzZXQuDQo+ID4NCj4g
PiBTaWduZWQtb2ZmLWJ5OiBCcmFuZG9uIFNsb2FuZSA8YnNsb2FuZUBvd2xjeWJlcmRlZmVuc2Uu
Y29tPg0KPiA+IC0tLQ0KPiA+ICBsaWJzZWxpbnV4L3NyYy9jaGVja0FjY2Vzcy5jIHwgMTMgKysr
KysrKysrKystLQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgMiBkZWxl
dGlvbnMoLSkNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9saWJzZWxpbnV4L3NyYy9jaGVja0FjY2Vz
cy5jDQo+ID4gYi9saWJzZWxpbnV4L3NyYy9jaGVja0FjY2Vzcy5jIGluZGV4IGVhNWJiMjBjLi44
Zjg3MzliNSAxMDA2NDQNCj4gPiAtLS0gYS9saWJzZWxpbnV4L3NyYy9jaGVja0FjY2Vzcy5jDQo+
ID4gKysrIGIvbGlic2VsaW51eC9zcmMvY2hlY2tBY2Nlc3MuYw0KPiA+IEBAIC0xLDYgKzEsNyBA
QA0KPiA+ICAvKi0qLSBNb2RlOiBDOyBjLWJhc2ljLW9mZnNldDogODsgaW5kZW50LXRhYnMtbW9k
ZTogbmlsIC0qLSovDQo+ID4gI2luY2x1ZGUgPHVuaXN0ZC5oPiAgI2luY2x1ZGUgPHN5cy90eXBl
cy5oPg0KPiA+ICsjaW5jbHVkZSA8c3RkYm9vbC5oPg0KPiA+ICAjaW5jbHVkZSA8c3RkbGliLmg+
DQo+ID4gICNpbmNsdWRlIDxlcnJuby5oPg0KPiA+ICAjaW5jbHVkZSAic2VsaW51eF9pbnRlcm5h
bC5oIg0KPiA+IEBAIC0xOCw2ICsxOSwxMyBAQCBzdGF0aWMgdm9pZCBhdmNfaW5pdF9vbmNlKHZv
aWQpDQo+ID4gICAgICAgICAgICAgICAgIGF2Y19vayA9IDE7DQo+ID4gIH0NCj4gPg0KPiA+ICtz
dGF0aWMgYm9vbCBhbGxvd191bmtub3duKHZvaWQpDQo+ID4gK3sNCj4gPiArICAgICAgIHJldHVy
biBzZWN1cml0eV9kZW55X3Vua25vd24oKSA9PSAwIHx8DQo+ID4gKyAgICAgICAgICAgICAgKGF2
Y19zZXRlbmZvcmNlID8gIWF2Y19lbmZvcmNpbmcgOg0KPiA+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHNlbGludXhfc3RhdHVzX2dldGVuZm9yY2UoKSA9PSAwKTsNCj4gDQo+IEFw
b2xvZ2llcyBmb3Igbm90IGNhdGNoaW5nIHRoaXMgZWFybGllciwgYnV0IHRoZXJlIGFyZSB0d28g
bW9yZSBjYXNlcyB3aGVyZSB0aGlzDQo+IGNhbiBlbmQgdXAgcmV0dXJuaW5nIHRydWUgZm9yIGFu
IHVua25vd24gY2xhc3MvcGVybSB3aXRoIGRlbnlfdW5rbm93bj0xLg0KPiBBbiBvYmplY3QgbWFu
YWdlciBjYW4gY2FsbCBhdmNfb3BlbigpIHdpdGggQVZDX09QVF9TRVRFTkZPUkNFIGZvcmNpbmcN
Cj4gZW5mb3JjZW1lbnQgYmVmb3JlIGl0cyBmaXJzdCBzZWxpbnV4X2NoZWNrX2FjY2VzcygpIGNh
bGwuDQo+IE9uIHRoYXQgZmlyc3QgY2hlY2ssIGF2Y19pbml0X29uY2UoKSBjYWxscyBhdmNfb3Bl
bihOVUxMLCAwKS4NCj4gYXZjX29wZW4oKSBjbGVhcnMgYXZjX3NldGVuZm9yY2UgYmVmb3JlIGF2
Y19pbml0X2ludGVybmFsIHNlZXMgYXZjX3J1bm5pbmcNCj4gYW5kIHJldHVybnMuDQo+IFNvIHRo
ZSB0ZXJuYXJ5IG5vdyB1c2VzIHRoZSBzeXN0ZW0gbW9kZSByYXRoZXIgdGhhbiB0aGUgY2FsbGVy
J3MgbW9kZS4NCj4gV2l0aCB5b3VyIHBhdGNoIGFuZCBhIHBlcm1pc3NpdmUgc3RhdHVzIG1vZGUs
IHNlbGludXhfY2hlY2tfYWNjZXNzKCkgd2lsbA0KPiBhbGxvdyBhbiB1bmtub3duIGNsYXNzIG9y
IHBlcm1pc3Npb24gZXZlbiB3aXRoIGRlbnlfdW5rbm93bj0xLg0KPiBGdXJ0aGVyLCBzZWxpbnV4
X3N0YXR1c19nZXRlbmZvcmNlKCkgaW4gbmV0bGluayBmYWxsYmFjayBtb2RlIGlzIGEgY2FjaGVk
IHZhbHVlDQo+IHJhdGhlciB0aGFuIGEgZnJlc2ggZW5mb3JjZSBmaWxlIHJlYWQuDQo+IElmIHRo
ZSBuZXRsaW5rIHJlY2VpdmUgYnVmZmVyIGlzIGZ1bGwgYW5kIHdlIGVuZCB1cCBsb3NpbmcgdGhl
IHNldGVuZm9yY2UNCj4gbm90aWZpY2F0aW9uLCB3ZSBjYW4gZW5kIHVwIGFsbG93aW5nIHVua25v
d24gY2xhc3Nlcy9wZXJtaXNzaW9ucyBkZXNwaXRlDQo+IGRlbnlfdW5rbm93bj0xLg0KPiANCj4g
QSBmaXggZm9yIGJvdGggaXNzdWVzIHdvdWxkIGJlIHRvIHVwZGF0ZSBhdmNfaW5pdF9vbmNlKCkg
dG8gcmVwbGFjZSB0aGUgY3VycmVudA0KPiBpZiBzdGF0ZW1lbnQgdGhhdCBzZXRzIGF2Y19vayB0
bzoNCj4gICAgIGlmIChzZWxpbnV4X2VuYWJsZWQgPT0gMSkNCj4gICAgICAgICBhdmNfb2sgPSBh
dmNfcnVubmluZyB8fCBhdmNfb3BlbihOVUxMLCAwKSA+PSAwOyBhbmQgdG8gaW50cm9kdWNlIGFu
ZA0KPiB1c2UgYSBzZWxpbnV4X3N0YXR1c19nZXRlbmZvcmNlX2N1cnJlbnQoKSBoZWxwZXIgaW5z
dGVhZCBvZg0KPiBzZWxpbnV4X3N0YXR1c19nZXRlbmZvcmNlKCkgYWJvdmUsIHdoZXJlDQo+IHNl
bGludXhfc3RhdHVzX2dldGVuZm9yY2VfY3VycmVudCgpIGlzOg0KPiBpbnQgc2VsaW51eF9zdGF0
dXNfZ2V0ZW5mb3JjZV9jdXJyZW50KHZvaWQpDQo+IHsNCj4gICAgIGlmIChzZWxpbnV4X3N0YXR1
cyA9PSBNQVBfRkFJTEVEKQ0KPiAgICAgICAgIHJldHVybiBzZWN1cml0eV9nZXRlbmZvcmNlKCk7
DQo+ICAgICByZXR1cm4gc2VsaW51eF9zdGF0dXNfZ2V0ZW5mb3JjZSgpOw0KPiB9DQo+IA0KPiBZ
b3UgY2FuIGVpdGhlciByZS1zcGluIHlvdXIgcGF0Y2ggdG8gaW5jbHVkZSB0aGVzZSBjaGFuZ2Vz
IG9yIEkgY2FuIGFwcGx5IHRoZW0NCj4gb24gdG9wLCB5b3VyIGNhbGwuDQo=
