Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253245;
	b=azjapMuJHT9/ecKTpxhenzR06Kh/J4JwfQ5Pi81NwuDjl8Y2qT3Zw7YRe9qCcQHeGLlI
	 JjHxSMsqxNAH02QlfZiecL6wyj+wxqrKaAphRh73QX5zUPisEzs/YoZjbaS0GK7vY5Dq9
	 wk+MRCVHydeTWoHW/K+glLwe+FQPGyOXtK1ORwIuFXLboSWl9bur7ivI4Icw4R38EhBDh
	 l+wNcJtln7PL20UIPJvkyTuW2mlzuRYEzAS7X1tUqZJEZ4EGyde+y6y87iudSy+0s55Ef
	 uSHQMGPXr0x/jQabrJx9ZtAPGtELB3X4ZVX0V90+qbtsR6DX49HIwE1Zhhm39wotfEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253245;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=0nZa0z0B0CeKXK+V5LoNxhqxrg3XLHFYvTocPsuNni8=;
	b=nkN6a+9Vj7AWkpjfZaqNeuZFsmlhBxdY2M/xwQGYLq9yZStjnKNGd1Ij+LN72SEgSfUI
	 5lPXoaZIm9fLy8Kqh0G7tOSZW/moh9g48oSocF2MiKyzqvXRJ5ogEvsC2a0t3/LTI3dZn
	 G7ga0Tlhw0y/R/tkUpMVrrjI/mpXUQk3bdDc/nYnNU6IQ1y2WRB7s/sw1PySv5QBwvd5p
	 p57k92AOfzPzA3+GZ59jCkqUSACQ7gSMA7G2mA5n3UsOKtxarBdI6qfyDciIJysI7TWdm
	 ZWaPReQwNehj8UmThoppc4P4JFxl8/2baKCqpFo1Lr95TSL/jbN9u+IeUOQAHiA2puQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=link.cuhk.edu.hk;
	spf=pass smtp.mailfrom=link.cuhk.edu.hk;
	dkim=pass header.d=link.cuhk.edu.hk header.i=@link.cuhk.edu.hk header.a=rsa-sha256 header.s=selector1 header.b=IA0ifO0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.127
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021127.outbound.protection.outlook.com [40.107.74.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B589A606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 13:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B589A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=link.cuhk.edu.hk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=link.cuhk.edu.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=link.cuhk.edu.hk header.i=@link.cuhk.edu.hk header.a=rsa-sha256 header.s=selector1 header.b=IA0ifO0J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKHS6YRt5JXIB1NDmuyT+au0NrV93R5gQAitWtiKg1tVlVAzicNtVpi3CrIgJ4QWV7RGXHw9OO17Gy8tq45H26JZ0xMrYY+C9s9vDRugn9rz4GoFI877KLLytUCOzHCs/3neBogIN5a5OHQh57IZErzd3PXGLU9rP3ko+OWeaa21R+mcpz2ainUjsZ+1XOCcC3mUrHA0F04FdgzLbzOFhIe+v1qTVeql2BLVWr2pl+6+yRyDlaEnunFywEy7niSXvv9TQzt8Nx+cYhKvC988363Ru5wMKjppMbPdfRFIPd/5SsLeYN/Xdjw9gTJti+Wj0JjWpfwAPDz61Qcw6mfPrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0nZa0z0B0CeKXK+V5LoNxhqxrg3XLHFYvTocPsuNni8=;
 b=lmALjr7Wi9Y8KmBBY+mLOJAraPqYFabYxvmY6e/Y0gxjBXLOn5Rw+UuBl6kgLWzBfOX5zxImuZsWuyIkf27X5/wQ7xe9AsQOc2eD3uccKOcPMLgz5GLTpGZ46W2i4ElykqHkVAHtPSCi61SvJjZmtjgVRguV95nZd+8nD+S0T5Wk/zjkrzGy/zq4S2fUK6jrTaAW0tpf/D5V5b24e87Mz/Fjz9+lpQ+r7W3aSybyAJNDCK4Vk1+c0hoBcnXXfC3GJjALBpBwjeVoaNsZuhBebHoqIIm3cI/pFstWqSP/LtWbcAPfpXiF/bkmQj/J96hp1Jo99aY8uvO2N5JEyhJJaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=link.cuhk.edu.hk; dmarc=pass action=none
 header.from=link.cuhk.edu.hk; dkim=pass header.d=link.cuhk.edu.hk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=link.cuhk.edu.hk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0nZa0z0B0CeKXK+V5LoNxhqxrg3XLHFYvTocPsuNni8=;
 b=IA0ifO0J57iARurb8Ky200NCyXyDDYP31U+p4iA4CWtvITeSkLOgFI68/73RXUGpzoZ2USMTrRaf8mbNpFPtqXfC5R5B0fjFtyEIseQAyQl8ld9G50xjFRJAijs4xieDnU4gumTOkqRVUjEbco/id6yRv7Q1Ddtg0EoOrtNDR6w=
Received: from TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:309::12)
 by TYYP286MB1548.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:118::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:00:42 +0000
Received: from TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM
 ([fe80::20ac:1502:6851:4e4a]) by TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM
 ([fe80::20ac:1502:6851:4e4a%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:00:42 +0000
From: "ZHUANG, Zeyang" <zyzhuang@link.cuhk.edu.hk>
To: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
CC: "jwcart2@gmail.com" <jwcart2@gmail.com>, "plautrba@redhat.com"
	<plautrba@redhat.com>
Subject: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
Thread-Topic: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
Thread-Index: AQHdi8sg7yhtm9Lu+ky+TpbaFGuYvw==
Date: Mon, 14 Dec 2026 13:00:42 +0000
Message-ID: <4C6B6272-E001-4699-A03D-012AFCB43603@link.cuhk.edu.hk>
Accept-Language: en-US, zh-CN, zh-Hans-HK
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=link.cuhk.edu.hk;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCP286MB2958:EE_|TYYP286MB1548:EE_
x-ms-office365-filtering-correlation-id: 74b0cd90-e3bd-43d9-d916-08df59e24298
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|786006|23010399003|41320700013|366016|18002099003|38070700021|10067099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 MMC1lqjGKXWL9u0k6xUui0B0vtEGd3JwYHWfVn7wXAtFbJDsjpI/Js6MSm3FbPXZ3fSO8/bXuMxPSP4gDZYLgFoRXDkSReMyUoUY2xRrzYRthoDGNdI0bUtK1Z1XEOWeb6A3NipLD5+U+dOpJpFwwQe11HBy8wIx5kFCsNExQ/1kzXhkdUyoWW4ycebWjiRuaEsO2BlEpVPZ5SbvZBWrr3QAZS5X8z29bwnz6t85CaAFj/BfJF69QoEjYNb38jo7A+kIGC6ZpE05XNNQ7x+Loi830sLS4PpsxM9R6SmDfAvru+qzQ5muMkmdAgXcwb/EwSqB01MpiiZiOvBLCe6hLX/yJrzr8x157tsof873KDbzJ+wXp8FosYRkm8GhjpVs1d2W1+H8BNr5HQPNRoKAiMJPnaPhcoeULmDoxyzx3KBGDVfqiRyMAdDHt/bEsLXmFYvyWIXnR7pQ89tgscpbmN33e7mPuJBmsdQiyHlwKQywdkLS6yEDkpIDoAc3y9dRuWY5YrDNa9LBvTFUoHF5i+ngUwt1XRLvwixE4NTshEFoiNlwen4FpxMYv1nnkwz10JmIFzMgrCqYcGCAntmna40Y28cIHB/2f4LSZzKAFYa9iAlnvm2eCgmgpMlysRA3smigh2otedoOLxbRPuD76KjFaygp9S9HaWc+Bo/+E1hR1vpzJIenTlRAjTj68igk7PwM5YIRpo5Kw6prxAoCoChW59iAK6dCQZeHlLk6t38=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(786006)(23010399003)(41320700013)(366016)(18002099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?UpPtebYAEEW1SzLju39OLt6nf4ROfZs3xosL49qiuMInngbm/eRrGK5nD0vJ?=
 =?us-ascii?Q?w5lQwvafunMDzevPlFsYulkKoW1+20vjAvauTTqU+sbRC87OtxmeFoQOa87n?=
 =?us-ascii?Q?NRWD+azRde3wvbCY811EGlSJe6xjuT9Vym00wuBc4NaCSa5txmA4QEey6LCJ?=
 =?us-ascii?Q?3aY/rfqF4xSdQ/fW8NXAfSeAa4Ad96MyCGr/3/3ZenLfh6GJB7KEksQbvPEu?=
 =?us-ascii?Q?wKViymDZTODTJVyV8eBd0sGK1wUokT0NDQy5HHT6TIGVR5DXI2Smqps65d5y?=
 =?us-ascii?Q?Y9oOuzEeQUW2kCQARBsxtOKIOzpTLGZv3d6yKtrH487uCIpNSJVqa8lYbBnG?=
 =?us-ascii?Q?jQga+ELfAJEJlGKJths+HgmUZsAYc9PpesmoE4EG72R2OnXuQwL+wj6NR+wh?=
 =?us-ascii?Q?3GPn5UtTCw4HMV/2w/S4aJZqqppy1xW5JesGI3bciGa1H1d+aqS6lRFujKQn?=
 =?us-ascii?Q?To5DMMDAeU+yyBjt4A9gAzi0dpPDI69eWhihlyguZ2flILWlagBQ5bfRy5aR?=
 =?us-ascii?Q?M+Sfc0KqxMOH4EvJwLos9sK8PBpOXQZP+DeubmSZG33j8C/HtVQBecsHZO45?=
 =?us-ascii?Q?cvtmozx+YTPHl9BPdwIromh72UtkUcQImnpfNpk53RHYTAcHmvxjU8PA8A1t?=
 =?us-ascii?Q?edbepG7urnrmJ80PjvSWVSW0VT0zz8b1AFraaoEbvd80klgsql+YwjinM+YV?=
 =?us-ascii?Q?wNHFMXfgu6ZVt2Fsw+plgyB1VGY0bw1jhXZKPo1W/qTU1hKR3hr7WKyWYQ6i?=
 =?us-ascii?Q?PsSi9Y5x/wthQCjEOba8phxZMAMIOj7xv/aUQiAyAmsaVUIKNWMhvYyler9Q?=
 =?us-ascii?Q?AxpPYH5P6zT6a3+1NGPYAODd5S1k4iN4AaNCx0+9YUeSOIhWQrI6+wLw5EOg?=
 =?us-ascii?Q?VaujynQW5jvplrYDN5r1lbescy3C+Ag8zV+DpATe5uLg+tODbop9gR9ScuYD?=
 =?us-ascii?Q?G/CsCYQoBXDhD4C/RH823JX1KUN0bnAsUg3T/gRLUK01scq/W2c1vfPKkbN9?=
 =?us-ascii?Q?DoBuz7MplMgOeHZcG43/IY+niSVogNpdyIHl/qIb3w2+RprhfCH85U3t9d6e?=
 =?us-ascii?Q?PQ3VjWcsfgeTVuvidsfOZHa4i8VOcEJNOD/SCTmg6OKn75XvmY9K66Z+R/h0?=
 =?us-ascii?Q?iqH7oFigvFkxK5tt4PqK+iYETTt5KKaeYXN+EcJyf52ct6uE7i+RwKyLskMA?=
 =?us-ascii?Q?m/FL7aAthz6dUUMmwkYMLEmzFBsSoy49VdS+grjItHF2mdkfmFQIPjnY837x?=
 =?us-ascii?Q?qrzIXzMXhBN1iZ9APReymPT4zP9Nt/4r17JEGIDzY4qmbXTItDRxx7ursnwb?=
 =?us-ascii?Q?b6a6JxS1zFFisAsPOXfFWKb9OtfFh/zQDBkKLkKUhE57+mwqGmppV++sK1sU?=
 =?us-ascii?Q?oq2zSRAwB+oYqSn1W0fSBBinjphmN6ze/rSUai9DOTBTrRE8EJcaVtsvFeQF?=
 =?us-ascii?Q?uymCs98SxCWkQjXR4XgU1jS56bI7w3bfj0EeGtsCpw8OmfjkX6pNja+St/LO?=
 =?us-ascii?Q?HSVxck9HwP7IW8qAvvI2eIvl+gFrgJHCLM2dtByH83t1IH90d7zqpNZHed7R?=
 =?us-ascii?Q?IKMoMV7k5oGPDqw+B9n/38YXc/Kcd6UY+EcoTFlKFhT+TeMwzQejxdYTRXtM?=
 =?us-ascii?Q?iddNyEblKfVINw+nkKdg/HvPWkB50c3nl3zN01Wx2LP+t8OqWr/h+UjMwR7y?=
 =?us-ascii?Q?txD/dSVdsWTGygXjIrvCFGQhopFgWPcBFmunUShnRmwINccKawbWpgUoUSQ1?=
 =?us-ascii?Q?6THoidPlRPCzfvZuOV3yD7yW0QTUxYU=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <9113954A06D0E0498B853F98959D38D1@JPNP286.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-AuthSource: TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 74b0cd90-e3bd-43d9-d916-08df59e24298
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 13:00:42.4193
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 528f4467-9372-4a5a-8c94-fa270285215d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MhcNweaAgU6V32Pr0GeNr24UAEoQGRxLqt1Ifie4Nj8A73ESoKzxIKGE14HvotWfSfY0DNyeusX8yhm93m4J36umR4+raKs4EN/IxsM/KYs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1548

Dear SELinux Maintainers,

I am a PhD student at The Chinese University of Hong Kong (CUHK). During ou=
r recent research, we identified a heap out-of-bounds read in libsepol's se=
pol_node_modify() (as well as two similar sites in libsepol/src/nodes.c), w=
here raw 4-byte or 16-byte binary IP address buffers are formatted with %s =
on error paths.

Please find the detailed report, minimal reproduction program, and suggeste=
d fix below.

1. Affected versions and upstream status
- Reproduced on libsepol 3.4 (malformed error message visible in output) an=
d on latest upstream master commit b0e245aae251 (AddressSanitizer reports a=
 heap-buffer-overflow read).
- Fault sites on master: libsepol/src/nodes.c:327-328 (and the same pattern=
 at nodes.c:227 and nodes.c:286), libsepol/src/node_record.c:97/104 (alloca=
tion of raw address buffers), and libsepol/src/debug.c:65 (vfprintf).

2. Summary & Root Cause
sepol_node_key_create() allocates 4 bytes (IPv4) or 16 bytes (IPv6) via mal=
loc() and fills them with inet_pton-style binary data (node_record.c:97, 10=
4). These buffers are raw binary bytes, not NUL-terminated strings.

In libsepol/src/nodes.c (lines 301-328), sepol_node_modify() unpacks the ke=
y into addr and mask and formats them directly with %s on the err: path:

    sepol_node_key_unpack(key, &addr, &mask, &proto); /* raw 4/16-byte buff=
ers */
    if (node_from_record(handle, policydb, &node, data) < 0)
        goto err;
    ...
err:
    ERR(handle, "could not load node %s/%s (%s)", addr, mask,
        sepol_node_get_proto_str(proto));

When none of the 4 (or 16) binary address bytes happens to be zero, ERR() -=
> sepol_msg_default_handler() -> vfprintf() reads past the heap allocation =
until it encounters a zero byte in adjacent heap memory. The exact same pat=
tern is present at nodes.c:227 and nodes.c:286.

3. Minimal Reproduction (Public API)

#include <sepol/sepol.h>
#include <sepol/policydb.h>
#include <sepol/node_record.h>
#include <sepol/context_record.h>
#include <stdio.h>

int main(void)
{
    sepol_handle_t *h =3D sepol_handle_create();
    sepol_policydb_t *p =3D NULL;
    if (sepol_policydb_create(&p) !=3D 0) return 2;

    const char *buf =3D "21.22.33.44";
    sepol_node_key_t *key =3D NULL;
    if (sepol_node_key_create(h, buf, buf, 0 /* IP4 */, &key) !=3D 0 || !ke=
y)
        return 2;

    sepol_node_t *node =3D NULL;
    if (sepol_node_create(h, &node) !=3D 0 || !node) return 2;
    sepol_node_set_addr(h, node, 0, buf);
    sepol_node_set_mask(h, node, 0, buf);

    sepol_context_t *con =3D NULL;
    if (sepol_context_create(h, &con) =3D=3D 0 && con) {
        sepol_context_set_user(h, con, buf);   /* undefined user triggers e=
rr */
        sepol_context_set_role(h, con, buf);
        sepol_context_set_type(h, con, buf);
        sepol_context_set_mls(h, con, buf);
        sepol_node_set_con(h, node, con);
    }

    int r =3D sepol_node_modify(h, p, key, node);
    printf("sepol_node_modify returned %d\n", r);
    return 0;
}

Build and run:
    cc -g -O0 -fsanitize=3Daddress poc.c -lsepol -o poc
    ./poc

Observed output without ASan (garbage bytes printed from heap over-read):
    libsepol.context_from_record: user 21.22.33.44 is not defined
    libsepol.context_from_record: could not create context structure
    libsepol.node_from_record: could not create node structure
    libsepol.sepol_node_modify: could not load node !,/!, (ipv4)
    sepol_node_modify returned -1

Expected error line:
    libsepol.sepol_node_modify: could not load node 21.22.33.44/21.22.33.44=
 (ipv4)

4. AddressSanitizer Report

=3D=3D9=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x502=
000000134
READ of size 5 at 0x502000000134 thread T0
    #0 printf_common(void*, char const*, __va_list_tag*)
    #1 vfprintf
    #2 sepol_msg_default_handler libsepol/src/debug.c:65:2
    #3 sepol_node_modify libsepol/src/nodes.c:336:2

0x502000000134 is located 0 bytes after 4-byte region [0x502000000130,0x502=
000000134)
allocated by thread T0 here:
    #0 malloc
    #1 node_alloc_addr libsepol/src/node_record.c:99:14
    #2 sepol_node_key_create libsepol/src/node_record.c:233:6

5. Suggested Fix
Convert the raw binary address and mask buffers back to textual form (e.g.,=
 via inet_ntop() or existing helper functions in node_record.c according to=
 proto) before passing them to ERR(), across all three ERR(... "%s/%s" ...)=
 sites in libsepol/src/nodes.c (lines 227, 286, and 327-328).

Thank you very much for your time and review.

Sincerely,

Zeyang Zhuang
PhD Student
The Chinese University of Hong Kong=
