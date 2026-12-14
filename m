Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274974;
	b=B7cJ3D01GzpAiVajdHGPSmiSwjl+/CeAFMdfT2jf6ZFuzVFdqAo0TAIqGkooSUA907CA
	 oiBtu+vlwZOfReH5vzr2nBWBA1KfSQ+kDtc+uY0E825L3ZIR1i9p/16Iu2lb8tO81Twb4
	 si0sYQrZupuGEDRdYOfQ/l/uAlT5rJoF0oVXD6RSLyOvPTTQeqj+lo/Iy0Aa9GZcIdz+g
	 aOQIQ6OjbD1E/0qoWDuSyeyqkcuh2VqBK6Ug9Auj9pzhvgDg/jUW+pPOkrxYX4vdj4arB
	 jodvzW3a3y5jMjZ6yVIw/oMnVzzzAs0eLq8/8lOvf1G8kBzMh6Er14nTsNCSb3+tYRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d+yY4Mo/CObCtRWr4se3+F3ojpexxwD0EM5EPpezu5w=;
	b=FnoFwcpEqep/3rOQ9ngdvsSSNjwD0UfwB5wWJMRCNsywMkoi8ljJoZCzklEjRxNv7uhY
	 ymeH6oBVcEzBZpbe7TgoxefVE7R7l9Dmo50piT0YQWAGTk5wZmUm/OhFWr6lhpUeEUJDx
	 2I1O+Ir4jWfyLq5bdm41nW69/yZ+GI5peadpdcIqtdiNFMwWRHQF07HmfCKHVQAihP8WE
	 gnxSa6S9haWcQCIH/j/hQjrz0B601Er2e3n8iywz0V5u9mRJkGOabGnNbI0hKseQtasDV
	 62IdiANgJFtHutuutBGh0d7bl8JBPbE2JnDzj21Mm9ku4Rh5Zoim4pQFzyTgj0Dh7NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS2Oo+Yl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8206606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8206606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS2Oo+Yl
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7a47e4595so1202517b3.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274973; cv=none;
        d=google.com; s=arc-20260327;
        b=IGHkU2aFrVzRr9JfehZfPBIq55gHpTsmxrFvkfSXx6VTgx9/HrFSvAV5mQlEpOwuxR
         lOubSwgHJPmMOKQsLmd4bK/4S+t2CcFF6DE5zMSh+r5CYVoDhLl3Vk/MWVcWSRB2enAc
         PE4EtAanupXq6zurDLDDvJYDKRQngQa+12KprR49uAqLupgq8Zd7ogXTDQcp+4h5Fvzf
         XSbeuYvMt+To/sbhPA9s2YCOIwYzHuxT2tffh7AP+6QPhj7StxAqb4NFoerwtF4t4jKB
         n/u9U3jZ8io23zjMydvsvs5aQz4kYNJQDoaS8JarhlPI+JSx6HXkKbm/bQ41qFfSXwjz
         W9mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d+yY4Mo/CObCtRWr4se3+F3ojpexxwD0EM5EPpezu5w=;
        fh=YWqeBO5sQF07yrl1A08JQvvcgSTUCvUxgI0YcvV2awU=;
        b=lIxTGQGUWTM+G2wVZHlJlljiFJIilVVuprBgXT3UqrZLiSPIa+ChjB07F7ft+CiX1A
         opxgw6OnRwnG6tLPdnFNxxRFi18N+Bl6efiPsqQmP2WmrLMRbCGnvmT5l893r6JezfUF
         VFsbSsMV2ImMl2lDPASLyYhPVEGINycAFmMmDg68e+x+4z4CDbceI5qo53XmwkhJhNJ0
         nrG5u+zYRBeDUlcxRQDMZpvxUUrfrKAVFDB8pE77ZSKwujYgvGStPGBJoSQaGNvDYgSV
         Vpq45A1VoH3P3ayo7DLQBdahXltfejHXJY5rVk8ltrZleV4UXQ/Uuu5ApHBcJOcwlkkr
         FYBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274973; x=1797879773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+yY4Mo/CObCtRWr4se3+F3ojpexxwD0EM5EPpezu5w=;
        b=oS2Oo+Yl/afWLF6mo/famfFZuBe2sWk9ngqzSMh7ZNwkUFGm/INCCYBgh/kapxFGOG
         aNqVtYvrd6HlZM+39c0pvdEIeJmnyMnigMqQhuwUcFakIsfOao0iOOM+E/oX8bbeqYIN
         uGcvo7b8FbXngu9T62pBrlhqrMhOQ6tehshz2edwEP2YaoABS9iwYHT8rLybZTi9iC5E
         qM0piOXYXRszaYBBlWZ9NBAcM0qGrtga5bTijkBTN0oxiyLsRlPI7P5kfDZzUaQEcRE8
         cDfOdgXA+WQudK/SjMJRwJhYUHyy9YklGUM+mnZwIhNznzH09iMsYJoH+2NIYIpwSryk
         6Fmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274973; x=1797879773;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+yY4Mo/CObCtRWr4se3+F3ojpexxwD0EM5EPpezu5w=;
        b=nsBzElC/B8CRZQwEcdw9QGKtBmen59y59mP4e/yatrOKkQ4iYnXI48pMHn+56D0YPn
         MigXeUJ3E428LQtKM5qNzFINrrpyG9gWd3YfFeRog+pEroxToRF/ALzMD8TW5ap5zv6o
         F5Az9wHP4MSN+39RLeQ1WqtXKiKokbS+OsXVZolsUBRBNhuVxk7Rj3gVSkR0pIBlk4EU
         b5Q3p7A1VTnDg7+Urredp/f+3jxHj399ZnPZzlAVf7bXnChxBUuIIYy+FaTSaVU63U/z
         +nl5cfmuCywcuUiBmG5GYt1eKKvBOB2rhRfWz0hX3KAJZbv0sZFWmefgOK8GQDTUdE2c
         uI8g==
X-Gm-Message-State: AB4q+uE3Hn9jIKvxbZrIOaDbO4O57i7/jZDWudyaxbrvj3TnMdRQ/B/+
	T0mca2SlVZm/bxpDYiwUQnXooHPGw5ULoqhdOmrpWul7sZ7C45w9qy1JbmE7YmTMu1maHjJbfJd
	b8Xi49OPOeW3udVR/dAo0yWSMeaC6mGo=
X-Gm-Gg: AZFdTZfrFiyxa1YfXddJauwVWdJeyPtRKjArGbEUYXzhqz3BSxj3IZb1ZrGXV0KzJyx
	qGXYZ3+g8j54u+clhopS5W/UpcxDos2So2398Qb62FJgJf1JraKIH4WgBF4gBzELZYN+nivP9Je
	9Ox+LY9zuVEJKtj9J3g8DolUSeDCsIU2j6mLgJERyaeW/fln1i4GTUQy4zDCxhWk8DFP9KUdJr+
	fbaCpTFl2iLniqClznksMI8z5wBwBRXndvRxptyr11qD2FGV2KYmQGHGKk7yBnV6ebh7qU5rhEq
	4Qtx2HDXN7jlN2t09P/jms2i5YzzVFw7zsmJ2/pFgdWo7zNskZ+mRw16yCkozmb5ZufP1edJMNj
	n8ez9M8vtPnOCdEFmL8flBDHnHsg5ylorbktPG4zh7bO2xc+NGO/CaZW8eda5/0ocaKINZ4Ak0f
	GhoEL26mFOt5ABpDyOBHhAr0RKLt0ftic8V0b6DAVvSCZ6sAdetTememaRT1wTL3IX4ato88RS8
	TRf0Er6gOTWgsy3MoVT0NjRXezL6A==
X-Received: by 2002:a05:690c:4d0a:b0:8b3:150b:43e1 with SMTP id
 00721157ae682-8b7a09b0e92mr4695277b3.21.1797274972748; Mon, 14 Dec 2026
 11:02:52 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4C6B6272-E001-4699-A03D-012AFCB43603@link.cuhk.edu.hk>
In-Reply-To: <4C6B6272-E001-4699-A03D-012AFCB43603@link.cuhk.edu.hk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 14:02:42 -0500
X-Gm-Features: Aa3M54p87yKH32t_cWBq8YNsVwSAc9_xMyjdY94xYSrr-sP8LYW2ctaOzi8UsdA
Message-ID: <CAEjxPJ4+n0EpcvJxjP67M_xrn2_4YZsu3QaB9Yc3B2yYE6AjPg@mail.gmail.com>
Subject: Re: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
To: "ZHUANG, Zeyang" <zyzhuang@link.cuhk.edu.hk>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "jwcart2@gmail.com" <jwcart2@gmail.com>, 
	"plautrba@redhat.com" <plautrba@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:00=E2=80=AFAM ZHUANG, Zeyang
<zyzhuang@link.cuhk.edu.hk> wrote:
>
> Dear SELinux Maintainers,
>
> I am a PhD student at The Chinese University of Hong Kong (CUHK). During =
our recent research, we identified a heap out-of-bounds read in libsepol's =
sepol_node_modify() (as well as two similar sites in libsepol/src/nodes.c),=
 where raw 4-byte or 16-byte binary IP address buffers are formatted with %=
s on error paths.
>
> Please find the detailed report, minimal reproduction program, and sugges=
ted fix below.
>
> 1. Affected versions and upstream status
> - Reproduced on libsepol 3.4 (malformed error message visible in output) =
and on latest upstream master commit b0e245aae251 (AddressSanitizer reports=
 a heap-buffer-overflow read).
> - Fault sites on master: libsepol/src/nodes.c:327-328 (and the same patte=
rn at nodes.c:227 and nodes.c:286), libsepol/src/node_record.c:97/104 (allo=
cation of raw address buffers), and libsepol/src/debug.c:65 (vfprintf).
>
> 2. Summary & Root Cause
> sepol_node_key_create() allocates 4 bytes (IPv4) or 16 bytes (IPv6) via m=
alloc() and fills them with inet_pton-style binary data (node_record.c:97, =
104). These buffers are raw binary bytes, not NUL-terminated strings.
>
> In libsepol/src/nodes.c (lines 301-328), sepol_node_modify() unpacks the =
key into addr and mask and formats them directly with %s on the err: path:
>
>     sepol_node_key_unpack(key, &addr, &mask, &proto); /* raw 4/16-byte bu=
ffers */
>     if (node_from_record(handle, policydb, &node, data) < 0)
>         goto err;
>     ...
> err:
>     ERR(handle, "could not load node %s/%s (%s)", addr, mask,
>         sepol_node_get_proto_str(proto));
>
> When none of the 4 (or 16) binary address bytes happens to be zero, ERR()=
 -> sepol_msg_default_handler() -> vfprintf() reads past the heap allocatio=
n until it encounters a zero byte in adjacent heap memory. The exact same p=
attern is present at nodes.c:227 and nodes.c:286.
>
> 3. Minimal Reproduction (Public API)
>
> #include <sepol/sepol.h>
> #include <sepol/policydb.h>
> #include <sepol/node_record.h>
> #include <sepol/context_record.h>
> #include <stdio.h>
>
> int main(void)
> {
>     sepol_handle_t *h =3D sepol_handle_create();
>     sepol_policydb_t *p =3D NULL;
>     if (sepol_policydb_create(&p) !=3D 0) return 2;
>
>     const char *buf =3D "21.22.33.44";
>     sepol_node_key_t *key =3D NULL;
>     if (sepol_node_key_create(h, buf, buf, 0 /* IP4 */, &key) !=3D 0 || !=
key)
>         return 2;
>
>     sepol_node_t *node =3D NULL;
>     if (sepol_node_create(h, &node) !=3D 0 || !node) return 2;
>     sepol_node_set_addr(h, node, 0, buf);
>     sepol_node_set_mask(h, node, 0, buf);
>
>     sepol_context_t *con =3D NULL;
>     if (sepol_context_create(h, &con) =3D=3D 0 && con) {
>         sepol_context_set_user(h, con, buf);   /* undefined user triggers=
 err */
>         sepol_context_set_role(h, con, buf);
>         sepol_context_set_type(h, con, buf);
>         sepol_context_set_mls(h, con, buf);
>         sepol_node_set_con(h, node, con);
>     }
>
>     int r =3D sepol_node_modify(h, p, key, node);
>     printf("sepol_node_modify returned %d\n", r);
>     return 0;
> }
>
> Build and run:
>     cc -g -O0 -fsanitize=3Daddress poc.c -lsepol -o poc
>     ./poc
>
> Observed output without ASan (garbage bytes printed from heap over-read):
>     libsepol.context_from_record: user 21.22.33.44 is not defined
>     libsepol.context_from_record: could not create context structure
>     libsepol.node_from_record: could not create node structure
>     libsepol.sepol_node_modify: could not load node !,/!, (ipv4)
>     sepol_node_modify returned -1
>
> Expected error line:
>     libsepol.sepol_node_modify: could not load node 21.22.33.44/21.22.33.=
44 (ipv4)
>
> 4. AddressSanitizer Report
>
> =3D=3D9=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x5=
02000000134
> READ of size 5 at 0x502000000134 thread T0
>     #0 printf_common(void*, char const*, __va_list_tag*)
>     #1 vfprintf
>     #2 sepol_msg_default_handler libsepol/src/debug.c:65:2
>     #3 sepol_node_modify libsepol/src/nodes.c:336:2
>
> 0x502000000134 is located 0 bytes after 4-byte region [0x502000000130,0x5=
02000000134)
> allocated by thread T0 here:
>     #0 malloc
>     #1 node_alloc_addr libsepol/src/node_record.c:99:14
>     #2 sepol_node_key_create libsepol/src/node_record.c:233:6
>
> 5. Suggested Fix
> Convert the raw binary address and mask buffers back to textual form (e.g=
., via inet_ntop() or existing helper functions in node_record.c according =
to proto) before passing them to ERR(), across all three ERR(... "%s/%s" ..=
.) sites in libsepol/src/nodes.c (lines 227, 286, and 327-328).
>
> Thank you very much for your time and review.

Thanks for the report. Is this something for which you would like to
submit a patch (via git send-email to the list), or are you just
asking us to fix it?
