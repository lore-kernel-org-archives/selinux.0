Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297704;
	b=M2q4MN4FhBOy9bSNyCTGttJSc5O1z+uxwBqIncipr4lShYHCyBH2qa+iffE4xSA4/gdb
	 aXTMM2Ji+jpXRwqpq14Snnk/Ks7JMv5NGRwCptCFwVeXBz8a1xf9BSEgU1X5bW/4LlHxl
	 WHrnzadZsqfDJwHIID72FXYMtWedpmgITL+XyJ2Klb554kRBB+vFX/SSxpozdk3olAR5B
	 HWsNWhqNKdnym1omexHskZS6SMIy7VPH/ZKxQ3V7SNc3MmCqMVbHxYxXjuTtgGrUBZwWZ
	 A/7KuI0aN+rkuWlC/CufrWExuH1wbAfVNymyqJQofK2oiWQSYEFXGnkwTbkNwNyKQoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297704;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fIX6CisNHgGhsmh716qdXznV8/bNF5PGN8T63PXreLI=;
	b=wGWYV/rn3PV5ptGFo3EaJ6XZJYLCM87tf7Pc9ojvnNpLVrG5b5Vnb7r5qLdfOPSI5DXR
	 ZmDDvKIXFDgS8fFDGha1zA5Gt+IHpukbXray/tguN4TnIBStIe3LJZzYhpkseoUig7gol
	 n/I4OSDKQU/DO/hysK/M/fc53TAM1K8iNext109L/ZBrH4gMINTaOgzj3i3HgwCT9ZmMk
	 jzMT6pGZFVr/hbbSJiwZmqIfYsN+FsDT6EtqdMtgCATCo6EFUoqOc5Ve+MW9jLT49IFAk
	 ud1dg71TtvlvrN4Ri09TCZ9jNOainYv0X0duUvOjp+ZFSXMKR/jN8++Yx60P1KTd3xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=link.cuhk.edu.hk;
	spf=pass smtp.mailfrom=link.cuhk.edu.hk;
	dkim=pass header.d=link.cuhk.edu.hk header.i=@link.cuhk.edu.hk header.a=rsa-sha256 header.s=selector1 header.b=Zc0EPVCH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.73
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020073.outbound.protection.outlook.com [52.101.228.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9222E606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 01:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9222E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=link.cuhk.edu.hk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=link.cuhk.edu.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=link.cuhk.edu.hk header.i=@link.cuhk.edu.hk header.a=rsa-sha256 header.s=selector1 header.b=Zc0EPVCH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=szperrfcYuUcaEcR6Z0Er1m45D4rOX2NUOq1y83f7oqDoVWxK0vc2eHkIGqDxAOwpaDRBn8BIGROXDaI6ndlbRjKuA9b23JaYneEFOGPRNRajaOa2euAmkcZWvhwZFi3/pTvsSkSGCk+GpSMb3xNeWIyaVZQt2bGMQaw/80kBIjUMKzeXmwaVqZ7IhZPhnnmo11xjwqoOqM12OKs3ZLaTPW+fD0f0NSi+AOrQNNZvVbmmIjhL0yYVL1lQ1ujhCvUGAQWoWltTOi5FV5V1v2JfsphiLt3UUtUdLTvWSMmyw5LYIf9wLJHwA8wwFBKsTUuw1t0xRV+aboX+1Xf04qKqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fIX6CisNHgGhsmh716qdXznV8/bNF5PGN8T63PXreLI=;
 b=yMiGxBBHm03h30vpM7z+KCkDBJTBUS3gc1NYUNwYHxPOjj+o81pXoM2wKPUFzkUD9Z3aIYo4wQ9sDlAf+xjJGF/XEeBglbpChDRPycYkNb+NR95XJIYieypK0hJYx2t8GvLJQ2Ne+LlRIQIIaHsrhoYE7TMdyh+eHpRIK1atbktMdpoxzRMngKbO+4e2WaMM3UpZOVHEhdZ0mQYMDPfkwL8yJ1DLlS87S+U0S5ltUI1wCFAGxMtKjnlnmLyfQmNE2kQL+bEITPkwAEJFF4nrZAMatwxrcjiiGh6aa/9yL1B/QBfrzgWuWtj//LJQtCBrrszZ65wZJlWE0hm0fg7xJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=link.cuhk.edu.hk; dmarc=pass action=none
 header.from=link.cuhk.edu.hk; dkim=pass header.d=link.cuhk.edu.hk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=link.cuhk.edu.hk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fIX6CisNHgGhsmh716qdXznV8/bNF5PGN8T63PXreLI=;
 b=Zc0EPVCHQO5/3WSS8ML9T1olF81zYqdOXDDuXM4dBqlYL68FyiYqUHE7Z+jDusG18nHAeHA4y268MrOONfTLSON4EEun/tDDyWQMoe2u7ECaI4KbT2/ZXe9B6DgGzLvGe0/uePeQkvV5/anGXQlOxop3z3CkRA62qt3IaBuSuUc=
Received: from TY3P286MB2951.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:316::13)
 by OSCP286MB5658.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:3ca::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:21:41 +0000
Received: from TY3P286MB2951.JPNP286.PROD.OUTLOOK.COM
 ([fe80::90ff:1730:3891:297f]) by TY3P286MB2951.JPNP286.PROD.OUTLOOK.COM
 ([fe80::90ff:1730:3891:297f%2]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 01:21:41 +0000
From: "ZHUANG, Zeyang" <zyzhuang@link.cuhk.edu.hk>
To: Stephen Smalley <stephen.smalley.work@gmail.com>
CC: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "jwcart2@gmail.com"
	<jwcart2@gmail.com>, "plautrba@redhat.com" <plautrba@redhat.com>
Subject: Re: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
Thread-Topic: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
Thread-Index: AQHdi8sgo8JVMbnZ40OHPzqLvaEtwbdc480AgABp1gA=
Date: Tue, 15 Dec 2026 01:21:41 +0000
Message-ID: <DF5165FD-EF7C-46E6-8DED-AACF0A577CAC@link.cuhk.edu.hk>
References: <4C6B6272-E001-4699-A03D-012AFCB43603@link.cuhk.edu.hk>
 <CAEjxPJ4+n0EpcvJxjP67M_xrn2_4YZsu3QaB9Yc3B2yYE6AjPg@mail.gmail.com>
In-Reply-To:
 <CAEjxPJ4+n0EpcvJxjP67M_xrn2_4YZsu3QaB9Yc3B2yYE6AjPg@mail.gmail.com>
Accept-Language: en-US, zh-CN, zh-Hans-HK
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=link.cuhk.edu.hk;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3P286MB2951:EE_|OSCP286MB5658:EE_
x-ms-office365-filtering-correlation-id: a4029d62-99e5-45a9-22b6-08df5a49c604
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|41320700013|1800799024|366016|376014|786006|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|6133799003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 3TVaiL6/yf4wk5KwNtgMc7nzMRjLz0NmcxhzIRB4fEh/AFaMVW/aJ8yWE29KbzwoUNvQMq1iXDetSZetS+R3ElAq0mTlDOPRAYVxC+rDIfb+A9XTsGOjrlkJf9yL3MH8Z/Ukel8LnKhc929kJYIu6kADDY6HMVCHC80V6n2BToBhl9yxC57biHTHOSj0AVxYYYfIE1uSMKz11M9p4vGbduXocghf+A+qWL09OzEZVA0NH79qHz5+u2fLJBeA7oBifg63JkgZfYptN4WTdXrhqMYbRbLPnI1beB99mF29nHDfGmTgXMZmZagKIrYnmjiH/w5M2h2oEOtwMQHKGBzuYZK/UNKlVUOOKGEARjTdjrsPcWcaER7hPtXWWg1nAu4XgbKZCT23mC2WumoIsC+s0ai2naldA/VUVu/dHwcuI59nhq0Nn8Ng8HrwYca5mwJVwjBVeC9BizvJFFe8iF2+zioZdYAoNMv6vegrCrPcmW5YMCacmqYM1I1u5FMFISK6vhl0htTp2rLTN4Rqs6RCjkKk3AytudSL2Jp3cakeyDauFrWVvwAS9h9mCIm0nIlREja1q0tqh7bsm7jfBPG/lP3ybO2xG+UYq/tls0r/IpTyrNHVXAHl3SDPuvBrxsvwn5Yy7AfKGf1xJJHsKg7pvVqsVMg12UqKFEPQCPxljvD2yzyAe5vY/RXLgQxlsqXeXQ9s7guPjyFD/FpcgkrQRsvR+r0FXEX2cIsn1zIDwQI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3P286MB2951.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(41320700013)(1800799024)(366016)(376014)(786006)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VFVJNjQ0emlORTgvSENobUdIcHduQ1pSMExSSXIvZ3NYRzIvQU1wbzhYUzRq?=
 =?utf-8?B?ODRFb2RFSG14MmhZdjhyUERzYW5PcWgreHpZbTJRQ3RLbWpibTE5NUtHZUp0?=
 =?utf-8?B?T2ZscnA3djA2UFdWSTVUbEx4TkhpK1F3WDdBMG5nZ2p5MjZIcyt5WjZneW1R?=
 =?utf-8?B?b1g1S1JxSlp5REgxNlAzZVJKSmFtNmx5YkJza3dwN0tuS3Nnd1ZZdjdJZkdF?=
 =?utf-8?B?NEpRU05oZlk4ZmNHVU9wWGExSmo4Z3Q5a0tOUHVBWFlVUk5xUzZ2UkMyTGo1?=
 =?utf-8?B?ZFljMDYxL2NlelNHWkxqU1lOZWFFMXQwZFZMN0szb1c3K01YRW1FQnNwc01t?=
 =?utf-8?B?UWI0dkFDUXgxd1FqMnNHVXBnelFrZ0FnbUUrZnBIdFVxa2hOWnFkSG5RcEFv?=
 =?utf-8?B?aFBCZ0NMdVBLUWtjbmdSNVRLSTQ4dEhUeWtrNVlNTGp6dE1XSnFYUWR0bGxL?=
 =?utf-8?B?THo2SmVIVzZXbndOcTc5WEp3Wk9zUHh5S0NTVzNoTWo2ZnhvbEZsRGVudmtp?=
 =?utf-8?B?a294d3lyRFo1OFVybUN0eDBaem9TT1VaQnN0b2o4SVJteHk5Z0ZXVlY0M05G?=
 =?utf-8?B?THFBd2VWRk5nYXBDZSs1Z08wT1hLd2U0RDVLT1pXdnMzWml2QWNFQ21iZ2cx?=
 =?utf-8?B?bTFrR3Y4NWp5cU1hUkxpNFU2ZmxrbHN6R2ZpQXcvV0hDa3J4Zk50a3RUd1pY?=
 =?utf-8?B?WkRQS2l3amhDRS9CUk16SmFKeTVyS2g5Q2M0TENPYnkyNEJ5OVpUaXR0UUUw?=
 =?utf-8?B?TmU3eUJEcUFxQjJwSVZLSXRORGYvOFhCaEU1WGZmMysvQlJ2Tk1qQ3dMOXNn?=
 =?utf-8?B?d1FKMlpnTW82R3pVZ1NTTnFoZnRJcm1iZlVhcTh3aEhqbTZkUXM0ejI0eFE5?=
 =?utf-8?B?QXcxTGRJYnNTa2hMUTd4YlplL3N6MEdrS3p4bjZGWG9Ha0J5WDYzUGorMnUy?=
 =?utf-8?B?S2RsT1pNUGZlRUo1a1RQNUZUOWxCY2d1dzgvbm15d2VCa0NsNThoOWtnaU9w?=
 =?utf-8?B?Ty9WSnhYRTNDcjc5RzFIT292WUhxdmNjU252ZkJxSEJuMkNOZDgwU0dwbERL?=
 =?utf-8?B?L0dka0ZTMUtWUDF1b1ZGZEtJWGtsODdoSCtkZmFybHV2cWtuOEY4RytGRGk3?=
 =?utf-8?B?Tnd3aTJ6OGtZNXA1QzVZN09PVHdwd2loY2wzS1FhVjRUV1hsQ0RmNUx5bEVY?=
 =?utf-8?B?QVBRRGdCSXVGVkdoU1dnV3Y0R3N6Yk80SWNEVUFLcm9sTFlWYnV3YXNSUzVV?=
 =?utf-8?B?TGtCeUtieTM4Q0o5TkJBclNXTVhzaFdqRlhGUThkVEVnNkQvNUp6bXBPMXVZ?=
 =?utf-8?B?SFpGb1ZYRGIwTWx3U0twcGtLbytjaFRwM1p4Ny9WRzFMb09HSlVrZDVSd2Rq?=
 =?utf-8?B?NXFJNTZNNlBWYUw3RDBHVUdiT2VVLzhCMWtYZTF1bUF6QXY2RzBrcmhwZjNi?=
 =?utf-8?B?UWwwN2dMVW9HaFFNM0xhSnFXeVNjeENSa1dhd01OV0pPOG1sV3kwREZqTENN?=
 =?utf-8?B?VXpkMFA2ajJjMFNIQW9QNHZtanpIaDE3S0pnd0x2bnhoQmd0cEpHd0tsejBh?=
 =?utf-8?B?Y21LeVRNT2hnVjIwcTUzZ3NyWTdQenpBWGxFb0dWcXVTWmdpZEV3aVFZa2FX?=
 =?utf-8?B?N2pOdXd1SkpSektVSGlMbVdKSzlhbG04U0RhZlpIUkk0VmY2S1EyMmd1ekF0?=
 =?utf-8?B?QXA4NWwwTWNFaTZtbmFqeVVZdlZUaGV6SG5VTjB1S21pZUVVS0FqZkptcHN5?=
 =?utf-8?B?RGRzcURLVWlBRjBUT3E3QTdlakNUbGxUWmJRRGFnQkRJN0I3VXVoVlNvZFFX?=
 =?utf-8?B?QjZOUllrYnJwajJuZTJMOVlnblNSaENVSURiM3V4K1N2M1M2bVNBbUlVVVk2?=
 =?utf-8?B?aG1WeVZ5bVBuekkySVhVS0l4RlBuWWE4Q08wOG14SU5EUHZsTVBwQUdmQ2E1?=
 =?utf-8?B?cUpNWkpOaGxUYUZCSlJFaDlxdEFzWXNFUU1zcklhUjFmVDFWd3NCQnA3QjJM?=
 =?utf-8?B?TEZVaCtCWVByejZQT0ZhZXp4ZStGYWZFNFhiNmxNcjlyTGdSeXFtQ1owbThH?=
 =?utf-8?B?MUk2ZGhxclVaVi9iaUxmcFgzaDRPZDBUMkZ0a0kxVXVyYmtwMTRLQXV0NXBW?=
 =?utf-8?B?enFBbFQrY05WdXZ0RVlrWGlvK1pLSXhwNVZZeEV6UVlpVUxMWlVqb1B3T1or?=
 =?utf-8?B?aXdDaDJPN05uSlBWRHFxQXk5VVMwTjlLSEU3aml4a1E0UURzYVVnRkUzaGNG?=
 =?utf-8?B?dG52UURnVVlvc0dBYmxiTEpPNkZKS0lSTDNXcmpnR2xYeFJyN20rWUs3elFh?=
 =?utf-8?B?cVlhZWVYaVBHSlpvYmxKQ3lsNWhVSnVabFFEb0hTeXAweUh2Y2NOR1BJODUr?=
 =?utf-8?Q?G8PL85tw6ln3NEek=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9F5EE4BE726E6149BE756BECD46A9977@JPNP286.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: link.cuhk.edu.hk
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3P286MB2951.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a4029d62-99e5-45a9-22b6-08df5a49c604
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:21:41.0577
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 528f4467-9372-4a5a-8c94-fa270285215d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6AMjFbsWEsbGZBF4bVhffz0QZk6lQcqigk61v67eriYDu06i1zK7GVr/H+n49bdIETqaibsfrXYZy8Bn54X881oz6K7bu6iK1ysUwrXlARg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB5658

SGksIFRoYW5rcyBmb3IgeW91ciB0aW1lbHkgYW5kIGtpbmQgcmVwbHkhDQpBcyBJIGFtIG5vdCB2
ZXJ5IGZhbWlsaWFyIHdpdGggdGhpcyByZXBvc2l0b3J5LCBkbyB5b3UgbWluZCBmaXhpbmcgdGhp
cyBpc3N1ZT8gSSBhbSBhbHNvIG9rYXkgdG8gc3VibWl0IGEgcGF0Y2guIFdoaWNoIG9uZSBpcyBi
ZXR0ZXI/DQpCZXN0IHJlZ2FyZHMNCg0KPiBPbiAxNSBEZWMgMjAyNiwgYXQgMDM6MDIsIFN0ZXBo
ZW4gU21hbGxleSA8c3RlcGhlbi5zbWFsbGV5LndvcmtAZ21haWwuY29tPiB3cm90ZToNCj4gDQo+
IE9uIE1vbiwgRGVjIDE0LCAyMDI2IGF0IDg6MDDigK9BTSBaSFVBTkcsIFpleWFuZw0KPiA8enl6
aHVhbmdAbGluay5jdWhrLmVkdS5oaz4gd3JvdGU6DQo+PiANCj4+IERlYXIgU0VMaW51eCBNYWlu
dGFpbmVycywNCj4+IA0KPj4gSSBhbSBhIFBoRCBzdHVkZW50IGF0IFRoZSBDaGluZXNlIFVuaXZl
cnNpdHkgb2YgSG9uZyBLb25nIChDVUhLKS4gRHVyaW5nIG91ciByZWNlbnQgcmVzZWFyY2gsIHdl
IGlkZW50aWZpZWQgYSBoZWFwIG91dC1vZi1ib3VuZHMgcmVhZCBpbiBsaWJzZXBvbCdzIHNlcG9s
X25vZGVfbW9kaWZ5KCkgKGFzIHdlbGwgYXMgdHdvIHNpbWlsYXIgc2l0ZXMgaW4gbGlic2Vwb2wv
c3JjL25vZGVzLmMpLCB3aGVyZSByYXcgNC1ieXRlIG9yIDE2LWJ5dGUgYmluYXJ5IElQIGFkZHJl
c3MgYnVmZmVycyBhcmUgZm9ybWF0dGVkIHdpdGggJXMgb24gZXJyb3IgcGF0aHMuDQo+PiANCj4+
IFBsZWFzZSBmaW5kIHRoZSBkZXRhaWxlZCByZXBvcnQsIG1pbmltYWwgcmVwcm9kdWN0aW9uIHBy
b2dyYW0sIGFuZCBzdWdnZXN0ZWQgZml4IGJlbG93Lg0KPj4gDQo+PiAxLiBBZmZlY3RlZCB2ZXJz
aW9ucyBhbmQgdXBzdHJlYW0gc3RhdHVzDQo+PiAtIFJlcHJvZHVjZWQgb24gbGlic2Vwb2wgMy40
IChtYWxmb3JtZWQgZXJyb3IgbWVzc2FnZSB2aXNpYmxlIGluIG91dHB1dCkgYW5kIG9uIGxhdGVz
dCB1cHN0cmVhbSBtYXN0ZXIgY29tbWl0IGIwZTI0NWFhZTI1MSAoQWRkcmVzc1Nhbml0aXplciBy
ZXBvcnRzIGEgaGVhcC1idWZmZXItb3ZlcmZsb3cgcmVhZCkuDQo+PiAtIEZhdWx0IHNpdGVzIG9u
IG1hc3RlcjogbGlic2Vwb2wvc3JjL25vZGVzLmM6MzI3LTMyOCAoYW5kIHRoZSBzYW1lIHBhdHRl
cm4gYXQgbm9kZXMuYzoyMjcgYW5kIG5vZGVzLmM6Mjg2KSwgbGlic2Vwb2wvc3JjL25vZGVfcmVj
b3JkLmM6OTcvMTA0IChhbGxvY2F0aW9uIG9mIHJhdyBhZGRyZXNzIGJ1ZmZlcnMpLCBhbmQgbGli
c2Vwb2wvc3JjL2RlYnVnLmM6NjUgKHZmcHJpbnRmKS4NCj4+IA0KPj4gMi4gU3VtbWFyeSAmIFJv
b3QgQ2F1c2UNCj4+IHNlcG9sX25vZGVfa2V5X2NyZWF0ZSgpIGFsbG9jYXRlcyA0IGJ5dGVzIChJ
UHY0KSBvciAxNiBieXRlcyAoSVB2NikgdmlhIG1hbGxvYygpIGFuZCBmaWxscyB0aGVtIHdpdGgg
aW5ldF9wdG9uLXN0eWxlIGJpbmFyeSBkYXRhIChub2RlX3JlY29yZC5jOjk3LCAxMDQpLiBUaGVz
ZSBidWZmZXJzIGFyZSByYXcgYmluYXJ5IGJ5dGVzLCBub3QgTlVMLXRlcm1pbmF0ZWQgc3RyaW5n
cy4NCj4+IA0KPj4gSW4gbGlic2Vwb2wvc3JjL25vZGVzLmMgKGxpbmVzIDMwMS0zMjgpLCBzZXBv
bF9ub2RlX21vZGlmeSgpIHVucGFja3MgdGhlIGtleSBpbnRvIGFkZHIgYW5kIG1hc2sgYW5kIGZv
cm1hdHMgdGhlbSBkaXJlY3RseSB3aXRoICVzIG9uIHRoZSBlcnI6IHBhdGg6DQo+PiANCj4+ICAg
IHNlcG9sX25vZGVfa2V5X3VucGFjayhrZXksICZhZGRyLCAmbWFzaywgJnByb3RvKTsgLyogcmF3
IDQvMTYtYnl0ZSBidWZmZXJzICovDQo+PiAgICBpZiAobm9kZV9mcm9tX3JlY29yZChoYW5kbGUs
IHBvbGljeWRiLCAmbm9kZSwgZGF0YSkgPCAwKQ0KPj4gICAgICAgIGdvdG8gZXJyOw0KPj4gICAg
Li4uDQo+PiBlcnI6DQo+PiAgICBFUlIoaGFuZGxlLCAiY291bGQgbm90IGxvYWQgbm9kZSAlcy8l
cyAoJXMpIiwgYWRkciwgbWFzaywNCj4+ICAgICAgICBzZXBvbF9ub2RlX2dldF9wcm90b19zdHIo
cHJvdG8pKTsNCj4+IA0KPj4gV2hlbiBub25lIG9mIHRoZSA0IChvciAxNikgYmluYXJ5IGFkZHJl
c3MgYnl0ZXMgaGFwcGVucyB0byBiZSB6ZXJvLCBFUlIoKSAtPiBzZXBvbF9tc2dfZGVmYXVsdF9o
YW5kbGVyKCkgLT4gdmZwcmludGYoKSByZWFkcyBwYXN0IHRoZSBoZWFwIGFsbG9jYXRpb24gdW50
aWwgaXQgZW5jb3VudGVycyBhIHplcm8gYnl0ZSBpbiBhZGphY2VudCBoZWFwIG1lbW9yeS4gVGhl
IGV4YWN0IHNhbWUgcGF0dGVybiBpcyBwcmVzZW50IGF0IG5vZGVzLmM6MjI3IGFuZCBub2Rlcy5j
OjI4Ni4NCj4+IA0KPj4gMy4gTWluaW1hbCBSZXByb2R1Y3Rpb24gKFB1YmxpYyBBUEkpDQo+PiAN
Cj4+ICNpbmNsdWRlIDxzZXBvbC9zZXBvbC5oPg0KPj4gI2luY2x1ZGUgPHNlcG9sL3BvbGljeWRi
Lmg+DQo+PiAjaW5jbHVkZSA8c2Vwb2wvbm9kZV9yZWNvcmQuaD4NCj4+ICNpbmNsdWRlIDxzZXBv
bC9jb250ZXh0X3JlY29yZC5oPg0KPj4gI2luY2x1ZGUgPHN0ZGlvLmg+DQo+PiANCj4+IGludCBt
YWluKHZvaWQpDQo+PiB7DQo+PiAgICBzZXBvbF9oYW5kbGVfdCAqaCA9IHNlcG9sX2hhbmRsZV9j
cmVhdGUoKTsNCj4+ICAgIHNlcG9sX3BvbGljeWRiX3QgKnAgPSBOVUxMOw0KPj4gICAgaWYgKHNl
cG9sX3BvbGljeWRiX2NyZWF0ZSgmcCkgIT0gMCkgcmV0dXJuIDI7DQo+PiANCj4+ICAgIGNvbnN0
IGNoYXIgKmJ1ZiA9ICIyMS4yMi4zMy40NCI7DQo+PiAgICBzZXBvbF9ub2RlX2tleV90ICprZXkg
PSBOVUxMOw0KPj4gICAgaWYgKHNlcG9sX25vZGVfa2V5X2NyZWF0ZShoLCBidWYsIGJ1ZiwgMCAv
KiBJUDQgKi8sICZrZXkpICE9IDAgfHwgIWtleSkNCj4+ICAgICAgICByZXR1cm4gMjsNCj4+IA0K
Pj4gICAgc2Vwb2xfbm9kZV90ICpub2RlID0gTlVMTDsNCj4+ICAgIGlmIChzZXBvbF9ub2RlX2Ny
ZWF0ZShoLCAmbm9kZSkgIT0gMCB8fCAhbm9kZSkgcmV0dXJuIDI7DQo+PiAgICBzZXBvbF9ub2Rl
X3NldF9hZGRyKGgsIG5vZGUsIDAsIGJ1Zik7DQo+PiAgICBzZXBvbF9ub2RlX3NldF9tYXNrKGgs
IG5vZGUsIDAsIGJ1Zik7DQo+PiANCj4+ICAgIHNlcG9sX2NvbnRleHRfdCAqY29uID0gTlVMTDsN
Cj4+ICAgIGlmIChzZXBvbF9jb250ZXh0X2NyZWF0ZShoLCAmY29uKSA9PSAwICYmIGNvbikgew0K
Pj4gICAgICAgIHNlcG9sX2NvbnRleHRfc2V0X3VzZXIoaCwgY29uLCBidWYpOyAgIC8qIHVuZGVm
aW5lZCB1c2VyIHRyaWdnZXJzIGVyciAqLw0KPj4gICAgICAgIHNlcG9sX2NvbnRleHRfc2V0X3Jv
bGUoaCwgY29uLCBidWYpOw0KPj4gICAgICAgIHNlcG9sX2NvbnRleHRfc2V0X3R5cGUoaCwgY29u
LCBidWYpOw0KPj4gICAgICAgIHNlcG9sX2NvbnRleHRfc2V0X21scyhoLCBjb24sIGJ1Zik7DQo+
PiAgICAgICAgc2Vwb2xfbm9kZV9zZXRfY29uKGgsIG5vZGUsIGNvbik7DQo+PiAgICB9DQo+PiAN
Cj4+ICAgIGludCByID0gc2Vwb2xfbm9kZV9tb2RpZnkoaCwgcCwga2V5LCBub2RlKTsNCj4+ICAg
IHByaW50Zigic2Vwb2xfbm9kZV9tb2RpZnkgcmV0dXJuZWQgJWRcbiIsIHIpOw0KPj4gICAgcmV0
dXJuIDA7DQo+PiB9DQo+PiANCj4+IEJ1aWxkIGFuZCBydW46DQo+PiAgICBjYyAtZyAtTzAgLWZz
YW5pdGl6ZT1hZGRyZXNzIHBvYy5jIC1sc2Vwb2wgLW8gcG9jDQo+PiAgICAuL3BvYw0KPj4gDQo+
PiBPYnNlcnZlZCBvdXRwdXQgd2l0aG91dCBBU2FuIChnYXJiYWdlIGJ5dGVzIHByaW50ZWQgZnJv
bSBoZWFwIG92ZXItcmVhZCk6DQo+PiAgICBsaWJzZXBvbC5jb250ZXh0X2Zyb21fcmVjb3JkOiB1
c2VyIDIxLjIyLjMzLjQ0IGlzIG5vdCBkZWZpbmVkDQo+PiAgICBsaWJzZXBvbC5jb250ZXh0X2Zy
b21fcmVjb3JkOiBjb3VsZCBub3QgY3JlYXRlIGNvbnRleHQgc3RydWN0dXJlDQo+PiAgICBsaWJz
ZXBvbC5ub2RlX2Zyb21fcmVjb3JkOiBjb3VsZCBub3QgY3JlYXRlIG5vZGUgc3RydWN0dXJlDQo+
PiAgICBsaWJzZXBvbC5zZXBvbF9ub2RlX21vZGlmeTogY291bGQgbm90IGxvYWQgbm9kZSAhLC8h
LCAoaXB2NCkNCj4+ICAgIHNlcG9sX25vZGVfbW9kaWZ5IHJldHVybmVkIC0xDQo+PiANCj4+IEV4
cGVjdGVkIGVycm9yIGxpbmU6DQo+PiAgICBsaWJzZXBvbC5zZXBvbF9ub2RlX21vZGlmeTogY291
bGQgbm90IGxvYWQgbm9kZSAyMS4yMi4zMy40NC8yMS4yMi4zMy40NCAoaXB2NCkNCj4+IA0KPj4g
NC4gQWRkcmVzc1Nhbml0aXplciBSZXBvcnQNCj4+IA0KPj4gPT05PT1FUlJPUjogQWRkcmVzc1Nh
bml0aXplcjogaGVhcC1idWZmZXItb3ZlcmZsb3cgb24gYWRkcmVzcyAweDUwMjAwMDAwMDEzNA0K
Pj4gUkVBRCBvZiBzaXplIDUgYXQgMHg1MDIwMDAwMDAxMzQgdGhyZWFkIFQwDQo+PiAgICAjMCBw
cmludGZfY29tbW9uKHZvaWQqLCBjaGFyIGNvbnN0KiwgX192YV9saXN0X3RhZyopDQo+PiAgICAj
MSB2ZnByaW50Zg0KPj4gICAgIzIgc2Vwb2xfbXNnX2RlZmF1bHRfaGFuZGxlciBsaWJzZXBvbC9z
cmMvZGVidWcuYzo2NToyDQo+PiAgICAjMyBzZXBvbF9ub2RlX21vZGlmeSBsaWJzZXBvbC9zcmMv
bm9kZXMuYzozMzY6Mg0KPj4gDQo+PiAweDUwMjAwMDAwMDEzNCBpcyBsb2NhdGVkIDAgYnl0ZXMg
YWZ0ZXIgNC1ieXRlIHJlZ2lvbiBbMHg1MDIwMDAwMDAxMzAsMHg1MDIwMDAwMDAxMzQpDQo+PiBh
bGxvY2F0ZWQgYnkgdGhyZWFkIFQwIGhlcmU6DQo+PiAgICAjMCBtYWxsb2MNCj4+ICAgICMxIG5v
ZGVfYWxsb2NfYWRkciBsaWJzZXBvbC9zcmMvbm9kZV9yZWNvcmQuYzo5OToxNA0KPj4gICAgIzIg
c2Vwb2xfbm9kZV9rZXlfY3JlYXRlIGxpYnNlcG9sL3NyYy9ub2RlX3JlY29yZC5jOjIzMzo2DQo+
PiANCj4+IDUuIFN1Z2dlc3RlZCBGaXgNCj4+IENvbnZlcnQgdGhlIHJhdyBiaW5hcnkgYWRkcmVz
cyBhbmQgbWFzayBidWZmZXJzIGJhY2sgdG8gdGV4dHVhbCBmb3JtIChlLmcuLCB2aWEgaW5ldF9u
dG9wKCkgb3IgZXhpc3RpbmcgaGVscGVyIGZ1bmN0aW9ucyBpbiBub2RlX3JlY29yZC5jIGFjY29y
ZGluZyB0byBwcm90bykgYmVmb3JlIHBhc3NpbmcgdGhlbSB0byBFUlIoKSwgYWNyb3NzIGFsbCB0
aHJlZSBFUlIoLi4uICIlcy8lcyIgLi4uKSBzaXRlcyBpbiBsaWJzZXBvbC9zcmMvbm9kZXMuYyAo
bGluZXMgMjI3LCAyODYsIGFuZCAzMjctMzI4KS4NCj4+IA0KPj4gVGhhbmsgeW91IHZlcnkgbXVj
aCBmb3IgeW91ciB0aW1lIGFuZCByZXZpZXcuDQo+IA0KPiBUaGFua3MgZm9yIHRoZSByZXBvcnQu
IElzIHRoaXMgc29tZXRoaW5nIGZvciB3aGljaCB5b3Ugd291bGQgbGlrZSB0bw0KPiBzdWJtaXQg
YSBwYXRjaCAodmlhIGdpdCBzZW5kLWVtYWlsIHRvIHRoZSBsaXN0KSwgb3IgYXJlIHlvdSBqdXN0
DQo+IGFza2luZyB1cyB0byBmaXggaXQ/DQoNCg==
