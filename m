Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531484;
	b=bqoJzB4qinwbIgMpDnT2KGUWQF7P8VoD8D+GuRSYVo0AqLzm83oWfuxI7fVVNJoTODaH
	 taOL92Nvx21Og6fRPqEFYn92SADjXAcDgFx5A9HXNcLkiZWiyXkXle9gXcsJQ62+k8cqo
	 6Swz1Fa3J+DsV8GfJez/w1sbmYlFAaTWyJ7RIqAxYH9YK6D+JALwJCHvhSkN1JiYmwS1r
	 qC9hZ+jOe2lZBiwI7WdLpQ3kleeARuCLrsuPwGUuOStGI4fHflAL2n8Oo4YvApUugeYyi
	 OR+ngprwQw/QXy3VnsPacR+xg2fq+TWXJToms45x9+kNlfwmZ9Ya39rsJbeU8GRm/5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531484;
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
	bh=XKwCnKrsHssflOzaWaL9N1vlJw9SJaThUmk+pANNx48=;
	b=s6J435uHe2qCZ66ibdIooEsE/aKkuXutgLT89gG6JTD1iAhJe1Ms25IBMY5K3SvuebL7
	 Xm/suDFJhjxoKdBPIsi61w8lzHk1s94UE9BnPlDXdMvZFxUQpAR1wAE1rgdepWuN/jLkR
	 kGJUFrft5N9E08+MJpI93ceAyxiPRALiuKSo51rr99FXq381YKFvEMbguxTwu/u6/XY8z
	 uVFqmuPHean9+yuEf2h1teQ5KJ8djpcowuGYBjHkyVfssNVGDoKq9iv/ziErbze3ET+Y4
	 v0miQ8ed8iryjnkUM89aM5kbX/8uhbRj4odYEQBwXsH7BYZ8L+aMS9hVvGl4fAMxxUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=owlcyberdefense.com;
	spf=pass smtp.mailfrom=owlcyberdefense.com;
	dkim=pass header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=fCF6l4XJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.60
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0060.outbound.protection.office365.us [23.103.209.60])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCBA606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCBA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=owlcyberdefense.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=owlcyberdefense.com header.i=@owlcyberdefense.com header.a=rsa-sha256 header.s=selector2 header.b=fCF6l4XJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=EzTkoqjW7IcZFYWc+uqlnVSl06UEASZKZeXZcHJ4KDXIvVVL3BVejejnR1W5RTbcphfopjjKVUFCSPScvzRK8z8+TqXq9qbMHWOrLr8Zlo/Ujziir6j4gAX5+ZRVJ7jL9kqG5VZ7OZayqvVoqVZDqmGyYkcO+y1xcdB+PC1OaapSvwcj6FbMXl2Chipwh2PI+NGCEw9khtzavWh+ETczxobhbQMZlLZp0tl9EDRzQbDIVf/ihE+JsAYCNcA5v6sRa+J5QW2oZtox4Yx+sq2y/bvfjcEyxtZ1EIrFmkjBU+fJGKVI5ua4ZrkfxruBLW9tywn4u/j4pcU1/sE9Yo2hhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XKwCnKrsHssflOzaWaL9N1vlJw9SJaThUmk+pANNx48=;
 b=Vnpaqyr8QNaPQXE9O2PFOoKM5ss3Ij8jE3fdEn7GrGq112upOJPqFBFCr9kZYl4r/dOtn9tAvWIiaGsSIXFV9CV8k9yK1v8suJkWmiYYOlj7AR1+hJK5FvqO9q+6MnQe/R8DNH34nmFZ5uy9BGR4K/DlprskBANGRwBXypXR9J3DOhl77CKVroeo2utVTS3lRJs5rk3F3iiIDGgvhk0gPx1WXlpXkeo8yqJGvBcI75CwUxBEhVV1GFO1z9WDVAQUEyP/9aAA5gqIKILQHrFVQwXXzeKWQ34Gih+2oYLGPf+HQuKbA2K+BIFv6S564zRQ7Mj7dQ2m4wUrnxPXF61yPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=owlcyberdefense.com; dmarc=pass action=none
 header.from=owlcyberdefense.com; dkim=pass header.d=owlcyberdefense.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=owlcyberdefense.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XKwCnKrsHssflOzaWaL9N1vlJw9SJaThUmk+pANNx48=;
 b=fCF6l4XJtZa/MbsHolWXkN64L8yr1eRqST+MweHlKk9Gbud/SjhEifv0yKjIb4/7HygWl/ZM5MVsOQyPJjzMvs7bMtICrfBTc8dRbDy9C6ePMiJIxfGcrDVOteQ4I53+Aff+L66hfq6h8LxfFWGxxHhG8sYEP+Pb5SRULIKiDY6EwKoKwCKV6JJp8HAMAN5BfQ9BjoRORnGbDI0NpDF4F5dMzza41oY06HM8lZzbHhRqVjAtXk0a1jukoPSqNnqm9PZpIYQvUxzzYJfKHvhvp1jQhkFHgf4/5YrzwmWBIIWJpHenOKLIsGU38xgj5r/6zvrnR5IurBPv9Hip070Ypw==
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:195::18)
 by PH3P110MB1874.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1b4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 18:17:54 +0000
Received: from SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40]) by SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM
 ([fe80::1bbe:c51b:38ca:2a40%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:17:54 +0000
From: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, OWL Patch Submission -
 Brandon Sloane <bsloane_git@owlcyberdefense.com>
CC: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "Sloane, Brandon"
	<bsloane@owlcyberdefense.com>
Subject: RE: [PATCH v2 userspace 5/5] mcstrans: Support relative includes.
Thread-Topic: [PATCH v2 userspace 5/5] mcstrans: Support relative includes.
Thread-Index: AQHdjNZXVPML40eRl0Ka6EiNTed7YLdf8ywAgAGZBHA=
Date: Thu, 17 Dec 2026 18:17:54 +0000
Message-ID:
 <SA1P110MB16610A9265742893EE3911D5AC5DA@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
 <20261215205317.462-5-bsloane_git@owlcyberdefense.com>
 <CAEjxPJ79zwwe0S8XiKccVtYoffBE=HYiaWSx_FHc=Ddgg-cNRw@mail.gmail.com>
In-Reply-To:
 <CAEjxPJ79zwwe0S8XiKccVtYoffBE=HYiaWSx_FHc=Ddgg-cNRw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=owlcyberdefense.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1P110MB1661:EE_|PH3P110MB1874:EE_
x-ms-office365-filtering-correlation-id: 7749e1d3-d8e0-4142-671d-08df5c6a11e4
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|23010399003|1800799024|366016|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|56012099006|261021121427099003|18002099003|22082099003|261028144727099003|55112099003|261009223027099003|10067099003|38070700021|5023799004|4143699003|6133799003;
x-microsoft-antispam-message-info:
 COL8S58AiglIY1gWLNFGTxYojU1cYuVLoTSUaTq/bzr/L4mXSA7tcd/SXoWPnOG+JsFqydSy7lTJFLmwH8T6gx+C+Ts4M4qUFbzUKZId5CV4L+2tad89/UCFTypCe+iF4x9K2v1U8fRwN8o57EEyftcelffMx91YesdX8zbzhjKbSehiDNqtkdxjaCXCWeHRxmHwhrt9gBiRyunBZQSzKGTndOdJ4fmX4Y3c+BOpO8oEBaMdZ0GzoRu7DCFNcL32Yj31P50nDBTNNmGA6i3+oLO9hNTzBLPXiVmXrTucuG/sE6rupu8JudCvDWJTDMOExU2IiC1fyC10aGVK3UAHULCydMBHX9AwXvvKJxYtl1L7Q4k81uWO4jdbL7pmm8RYRnKNdH7nzM6J5BB7uB4HTQVM9/7uOuRFFBdqaRMM1uty8xzHvl2wgLTdpRszPx9xWPshAGA+qK7WsJuycCZPsHczpimpPzcN3GOJzb5FjfKo1KeBjdBY7aOVMmlZbnCzDiAw3yUkyABMIOOxHLFueZw3Gj0Ef4DSI9RbbAqQoeDnBz0IWZIYXkOiKlvINOSUd5Xorf3HnjJq4GIzffdjIHQDGbAZ4rINtd7Gusg8o35ujvj4n3sGyAWvtdPscYvK+l2YVYjCslYCNHSFkyNncrL/iL8PKCtJecdkStoLks/wLjYzjlZCMlGJwx1WTzuljVXa8W2ZZKjPnwKrhgiX4nHhJS6orJs+r44Uu5ENmFw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(23010399003)(1800799024)(366016)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(56012099006)(261021121427099003)(18002099003)(22082099003)(261028144727099003)(55112099003)(261009223027099003)(10067099003)(38070700021)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eXoxNU4yWnpqdEt1MUFadHNadHZhSWw2Nll4MDRMQTF0a2lkb2ZMVDAybmVB?=
 =?utf-8?B?bmN3MGl0QmlqeE4wa09Kak9ZRk9Xamc0RWtzbkZkblgzamprdVU0azBYb2g0?=
 =?utf-8?B?NW1sQlBWV0RleVExRExLUDN6MHNyU1RTY1hSRTlzaDlna1EyOVVFWkdoM3hX?=
 =?utf-8?B?Q0YwU0JoQjVPZmUyUXFHeGZObzhRVlo2QU1kVmd1K2EzQXRtSDU3NFhjMERO?=
 =?utf-8?B?ODNCVW93L2MyeG9teWtIRGVVM1BvRzZXV2o2VVNHYVVSYmRuci9QVG5hSU5p?=
 =?utf-8?B?aEZNNUhlSFZQajA2S3dpdUM5eWhaOVl5M3pqandFUUc5QURGMTVReU5GRjRw?=
 =?utf-8?B?TjZtQkVBOENhRzFsakVnS0xlakZYaWZEd055NjZxYWxMSTZ2Q0E3U2lWLzR5?=
 =?utf-8?B?OVBncTJ3MGRmaGdsVmpRYlZzUE5sMTVRczVhd3p3NFdaRnBvN3d2SjBZMVda?=
 =?utf-8?B?SVkrRGxIRjEzUXZvNGp2UnU2S3JpY2JMNFdXZFNUeDZkMUNXVktzM1NaTzhR?=
 =?utf-8?B?WjRXek9pSlFUVDhNY1V1dUpwTmdkWGQzV2JDdWJMOXNvTEVwS3h6QnZvTTRv?=
 =?utf-8?B?Qyt4L0UwUkJiQzlQdklJQS95a1p4YXkxQURFZWc1T3V0SDB5N0duMERDVjBX?=
 =?utf-8?B?Z0RzT000RGhSWWdaOTNBZ3VwM3Q5bGRoeGtYTzBDWnVaM2RTRDd6ZmhPSTJz?=
 =?utf-8?B?M2VnZ252M3NXZmxtTjVyOFh4dGhYOEd3UTFENEJlUURPVlFnWnNDR1ZkbUty?=
 =?utf-8?B?YzF3MXVMczdZV2piZGVwbnNMMlY2MXBHdUFna3ZmYjlUSjRPUUxZMmVwdERC?=
 =?utf-8?B?aDZaalc4OHpyOU5LOFhQUUJqdGIwZCsxbS9KTkJiSTdhMjlqMUpjMXQvWXhw?=
 =?utf-8?B?TGtNbEMraG5PNFhaQ3lCNys5U1NDQ0hlcS9uQ3RwRnJSU0loK1RMNFg3L2NK?=
 =?utf-8?B?SGh2YVV6YXR3clp6NUtsUHFWbnFOcGduOVkzd2VoZ1lXZFZpWCtjTktJQVFn?=
 =?utf-8?B?RmdEbEdQV244NGhPeWM1K2I3UWtJc2krRnpaSzQ0V3o1eS95eFJESUhaTVlo?=
 =?utf-8?B?UWdzOE1FWUFLdWJUOTlRT3dDWHRUdjV2b2VyeHB4eXUvakdDR1E5UXhuWk9k?=
 =?utf-8?B?Zzg1T0p4Ym41V1JPeUlYRnZ3RlI5eVdvZEFuMWtJUnFPNk53U2ErQ0hHUGhW?=
 =?utf-8?B?TXh1SlpOYWoxckJTc2ZzQlV1dGVBV01GK28wVWkvV0YrK1ZOSDV5K1JadVVt?=
 =?utf-8?B?K3JDbThVeEVTTmg1YlRScll4MWxROU90VGdaWG1semZDVHBKa2RjYmgxR3VL?=
 =?utf-8?B?TXdabldmaEFJdFViVkxpOXk3TDlaSXRoUFJMQUlqZCt1QnBwK3RrWE1nYkRy?=
 =?utf-8?B?VlJZckdDU1J4SFpoRmtWbjVkL015amRRL1NqNllTUTlUSXNOblo2VTBJNzhH?=
 =?utf-8?B?UkoyaUdyNGZaZW45VmZ5YmEyQUlYc01aWjdpNmdLdHdnKzBFdUJpSHNVNXhO?=
 =?utf-8?B?SHlxVUl4TWxLZ0Fzc1BoZjBIckRPRXRqeXpkR3VPNHAvajRKOU5iZVpvSGhm?=
 =?utf-8?B?SkNYRDFWNDZlZFpDMFBrRFh2akdnQnB5b3U2ZFBpTWkzRzFSNCt2Y2RVWVAr?=
 =?utf-8?B?NGY1VTFVWDJhU0p0alBVeTRwK3RoaUhJVW9WVnNRcGY1My95T2tqTHFYYmRT?=
 =?utf-8?B?RXYrTnBFS29jTUpWQVFvd3dudmtNRHV5TFl1OTgwZFQ0Kzc4RGlyRXNoays0?=
 =?utf-8?B?clVpbUNGa0JpRFlNTFNQWHYzU0lEWEI3b081eVZMRGxPTlEzMUU5eGgxbjdo?=
 =?utf-8?B?aVJyMlExMnV1cHBXUVpjaElUVDcweDR4NkRWQmpoSEpsUjhYWUFMV0hUSnVa?=
 =?utf-8?B?bEx5R1d5bUhyRmkwbWQzekV5YkllelBaWmFWRVAyTzZrQjNkOTBHbjE4anJz?=
 =?utf-8?B?Vm9td3VEQndRV08wUGdyL0hKaSsrV3Y3d296dXVycGZkQ1ZuZzlQRUxnODQy?=
 =?utf-8?B?R1ZGalM0OE0xeVRGb0R3NTIvNFcrMlhOWEEwTHNxWWhvdThpVTFwYUVzWDlj?=
 =?utf-8?B?ZnNjbW1DaHozMGlKVmhhVENCYkovUWlKKzdNd0o2TDBjMVhxRXhnQS9XeXhP?=
 =?utf-8?B?VjhnYit5SWlUdjZjS2FEQW4zMCt4bUJsQjJGSHNoVmtwREwxaUJvZlZ1MHli?=
 =?utf-8?B?aXFwS3g0dk42eWN3M05ueGNXVzRDZWJ3TnZDdm5jNnBSMkRNYXNhUDBmL0E3?=
 =?utf-8?B?RlFvZ2QrYXo1MlVrUTJYSTM0QXd3PT0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7749e1d3-d8e0-4142-671d-08df5c6a11e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:17:54.5666
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0c7a5d8a-53f7-44d2-b6c9-63bab40ba995
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB1874

DQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvbWNzdHJhbnMvbWFuL21hbjUvc2V0cmFucy5jb25mLjUN
Cj4gPiBiL21jc3RyYW5zL21hbi9tYW41L3NldHJhbnMuY29uZi41DQo+ID4gaW5kZXggZjYzZmZk
MGMuLjllZGM0OThkIDEwMDY0NA0KPiA+IC0tLSBhL21jc3RyYW5zL21hbi9tYW41L3NldHJhbnMu
Y29uZi41DQo+ID4gKysrIGIvbWNzdHJhbnMvbWFuL21hbjUvc2V0cmFucy5jb25mLjUNCj4gPiBA
QCAtMjUsNyArMjUsNyBAQCBjcmVhdGVzIGEgbmV3IGRvbWFpbiB3aXRoIHRoZSBzdXBwbGllZCBu
YW1lLg0KPiA+DQo+ID4gIC5UUA0KPiA+ICBJbmNsdWRlXGZSDQo+ID4gLXJlYWQgYW5kIHByb2Nl
c3MgdGhlIGNvbnRlbnRzIG9mIHRoZSBzcGVjaWZpZWQgY29uZmlndXJhdGlvbiBmaWxlLg0KPiA+
ICtyZWFkIGFuZCBwcm9jZXNzIHRoZSBjb250ZW50cyBvZiB0aGUgc3BlY2lmaWVkIGNvbmZpZ3Vy
YXRpb24gZmlsZS4gUmVsYXRpdmUNCj4gcGF0aHMgYXJlIHJlc29sdmVkIHJlbGF0aXZlIHRvIHRo
ZSBmaWxlIGNvbnRhaW5pbmcgdGhlIGluY2x1ZGUgc3RhdGVtZW50Lg0KPiANCj4gVGhpcyBpcyBu
b3QgdHJ1ZSB3aGVuIHNldHJhbnMuY29uZiBjb21lcyBmcm9tIGEgZmFsbGJhY2sgY29uZmlndXJh
dGlvbiByb290LA0KPiBhbmQgdGhhdCBpcyBteSBtaXN0YWtlLiBJbiBteSByZXZpZXcgb2YgdjEg
SSBzYWlkIHRoYXQgam9pbmluZyB0aGUgaW5jbHVkZSB0byB0aGUNCj4gbm9taW5hbCBkaXJlY3Rv
cnkgd291bGQgYWxzbyBnZXQgdGhlIGZhbGxiYWNrIGxvb2t1cC4gSXQgZG9lcyBub3QsIGJlY2F1
c2UNCj4gZ2xvYigpIHJ1bnMgZmlyc3QgYW5kIG9ubHkgbG9va3MgaW4gdGhhdCBkaXJlY3Rvcnku
DQo+IA0KPiBJZiBvbmx5IC91c3IvbGliL3NlbGludXgvbWxzL3NldHJhbnMuY29uZiBleGlzdHMs
IHNlbGludXhfcG9saWN5X29wZW4oKSBvcGVucyBpdCwNCj4gYnV0IHN0YXRlLT5maWxlbmFtZSBh
bmQgc3RhdGUtPmRpcm5hbWUgc3RpbGwgcmVmZXIgdG8gL2V0Yy9zZWxpbnV4L21scy4gV2l0aA0K
PiAiSW5jbHVkZT0uL3NldHJhbnMuZC94LmNvbmYiIGluIHRoYXQgZmlsZSwgSSBnZXQ6DQo+IA0K
PiAgIC9ldGMvc2VsaW51eC9tbHMvc2V0cmFucy5jb25mOjIgQ291bGQgbm90IGZpbmQgaW5jbHVk
ZWQgZmlsZQ0KPiAuL3NldHJhbnMuZC94LmNvbmYNCj4gDQo+IGFuZCBtY3N0cmFuc2QgZXhpdHMs
IGV2ZW4gdGhvdWdoIC91c3IvbGliL3NlbGludXgvbWxzL3NldHJhbnMuZC94LmNvbmYNCj4gZXhp
c3RzLiBJZiAvZXRjL3NlbGludXgvbWxzL3NldHJhbnMuZC94LmNvbmYgZXhpc3RzIHRvbywgdGhh
dCBvbmUgaXMgbG9hZGVkDQo+IGluc3RlYWQsIHdpdGhvdXQgYW55IG1lc3NhZ2UuDQo+IA0KPiBz
ZWxpbnV4X3BvbGljeV9vcGVuKCkgZG9lcyBub3QgdGVsbCB0aGUgY2FsbGVyIHdoaWNoIGZpbGUg
aXQgb3BlbmVkLCBzbyBmaXhpbmcgdGhpcw0KPiBwcm9wZXJseSBwcm9iYWJseSBuZWVkcyBhIGxp
YnNlbGludXggY2hhbmdlLiBJIHdvdWxkIGJlIGZpbmUgd2l0aCBkb2N1bWVudGluZw0KPiB0aGUg
bGltaXRhdGlvbiBoZXJlIGluc3RlYWQ6IHJlbGF0aXZlIHBhdGhzIGFyZSByZXNvbHZlZCBhZ2Fp
bnN0IHRoZSBkaXJlY3RvcnkNCj4gdW5kZXIgL2V0Yy9zZWxpbnV4LCBldmVuIGlmIHRoZSBmaWxl
IHdhcyByZWFkIGZyb20gYSBmYWxsYmFjayByb290LCBzbyBhDQo+IHNldHJhbnMuY29uZiBzaGlw
cGVkIHVuZGVyIC91c3IvbGliL3NlbGludXggc2hvdWxkIHVzZSBhYnNvbHV0ZSBwYXRocyBmb3Ig
aXRzDQo+IG93biBmcmFnbWVudHMuIENvbW1pdCBjZjdmN2YxNmU5MmQgYWxyZWFkeSByZWNvbW1l
bmRzIGFic29sdXRlIHBhdGhzDQo+IHRoZXJlLg0KPiANCg0KSSdtIGZpbmUgd2l0aCBkb2N1bWVu
dGluZyB0aGUgbGltaXRhdGlvbiBmb3Igbm93LCBidXQgSSB3b25kZXIgaWYgdGhlcmUgaXMgYSBi
aWdnZXIgaXNzdWUgaGVyZSB3aXRoIGhvdyBmYWxsYmFjayBkaXJlY3RvcmllcyBhcmUgaGFuZGxl
ZC4gQXMgaW1wbGVtZW50ZWQ6DQoiSW5jbHVkZT0vZXRjL3NlbGludXgvb3dsX3Rlc3Qvc2V0cmFu
czIuY29uZiIgZG9lcyBub3Qgc2VhcmNoIHRoZSBmYWxsYmFjayBkaXJlY3RvcnkgZWl0aGVyIChm
b3IgdGhlIHNhbWUgcmVhc29uLCBpdCBmYWlscyBhdCB0aGUgZ2xvYmJpbmcgc3RlcCBmaXJzdCku
IEFzIGZhciBhcyBJIGNhbiB0ZWxsLCB0aGUgb25seSB0aW1lIHRoZSBmYWxsYmFjayBsb2dpYyBh
Y3R1YWxseSB3b3JrcyBpcyBmb3IgdGhlIHRvcCBsZXZlbCBjb25maWcgZmlsZSwgYXMgdGhhdCBu
ZXZlciBnb2VzIHRocm91Z2ggZ2xvYmJpbmcuIFRoZSBmYWxsYmFjayBsb2dpYyBhbHNvIGludGVy
YWN0cyB3aXRoIHRoZSBhYmlsaXR5IHRvIGV4cGxpY2l0bHkgc2V0IHRoZSBsb2NhdGlvbiBvZiBj
b25mIGZpbGVzIGludHJvZHVjZWQgaW4gdGhpcyBzZXJpZXMuIA0KTWF5YmUgd2hhdCB3ZSB3YW50
IHRvIGRvIGlzIG1vdmUgdGhlIGZhbGxiYWNrIGxvZ2ljIHVwIHRoZSBzdGFjayBvdXQgb2YgdGhl
IHJlY3Vyc2lvbiwgc28gdGhhdCBpdCBvbmx5IGFwcGxpZXMgdG8gdGhlIHRvcCBsZXZlbC4gQXMg
eW91IHNheSwgdGhhdCB3b3VsZCBwcm9iYWJseSBpbnZvbHZlIGxpYnNlbGludXggY2hhbmdlcywg
YW5kIG1heSBpbnRyb2R1Y2Ugc29tZSBUT0NUT1UgY29uY2VybnMuDQpJZiB0aGF0IGlzIGEgY2hh
bmdlIHlvdSB3b3VsZCBiZSBpbnRlcmVzdGVkIGluLCBJIGNhbiBhZGQgaXQgdG8gbXkgYmFja2xv
ZyB0byB0YWtlIGEgY2xvc2VyIGxvb2sgYXQgbGF0ZXIuDQo=
