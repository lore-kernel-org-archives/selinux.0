Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797433869;
	b=fCs8frHrZHuyOcc6Nl6/I/YiACWYIciIf40Pp/mKd6uA9q5U43FLt0IwDbruNMcUnzcW
	 EKHyh87j1Wl/JdU0Fn62gjNhZmdoZwockQVTFQVKSww2sXmP2sQRq2kWP+tag0HFWys9p
	 kWcMiRzFk0QayZfDbnLuaPHI/zytc4WWK2aTsx9p7DaDFP5LvOkTv+blJoS7/QtNfhQZn
	 5c+BkwHGPCyeM/aHQGgDaOi3zz1ebLgpWNcTg0rkqkaHCrnINBx09O9/ligFS/oi/ll6I
	 LMB2dsETYcl+f6PfPt6tbHTTWrDytAhLLBFmWbMc3xJYKGAzdSSN9S4ng0kGmpa1NRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VmTlJvXTBCRHi0tk7dIB/TgPcjNlESRrQaRObW+Rgv8=;
	b=fJ6kAMkHn/WWCKyK56ABbIM5169gfxtcoMUFOglF10YlogcAbffsZNKAtXWo+QHx39uM
	 62aHakaqVWzKJmMfO2TGrg5tuctYMI6QZ4wEYYHcPNBTBT0vllI4x0xdfxENGPoQ1DHEM
	 rpzfjAVOuwwRSyuep02fBIIWMbNhn0ployT69i8m61Ep07ToUxXhXDYwgpI6O3d3WWj3q
	 G0GKXM/3TQTTom0XixFkERGW74caY/Rk/RhtpS1bGegWkzTzJQ2x28qRAuaZ9hHuxu91a
	 wHkkDN6VnXhklDw25AVREAbonmeeox1JH96EE0UywEa+Ffxy7UjYD/Pu9OYnIP5W1uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALWfki1u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0B0606A326
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0B0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALWfki1u
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b76a7ecf59so21866487b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:11:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797433868; cv=none;
        d=google.com; s=arc-20260327;
        b=Rr+VnhJvhDM/gcldeWSM0jx8jAs04/3aeirLMw/xlMoSDA6GxDS+GqVtCXuk9E7wON
         Bd2+KJ5mxTpyeJknDR4O/M1ZRlu+fmluZTylMa16hzFdHlsoG5h6HQxPGKsqWRSziJBQ
         oZh/fkgoezYjcDm8qGiMApBbQoBASudnWiaxDO/HnqySodl2R/Mdwwb4wfjsuROZ08pR
         7EfX8PzJZ8va9AV7hRFZLse+mxouPqRqRU8bSOlG7bmXRjIM3oOgiD6Fkl0r7WjzqAXW
         gmJeXopa4EG+mcMXTpNWw5YYkCZG0Bn/seBLu/pvGDFaoEMLrqoGE/DdCM0ArcAFsMan
         WTow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VmTlJvXTBCRHi0tk7dIB/TgPcjNlESRrQaRObW+Rgv8=;
        fh=YWqeBO5sQF07yrl1A08JQvvcgSTUCvUxgI0YcvV2awU=;
        b=UhjDLRkMQYYxmX6kIrWxUlxaKeqMYlFXHXpDmNFRmQt/qHgk/WLNVQP0Pkf3zVDw4i
         6xrhiBw1PWkDEaVZEoIcBKmmORSuo4cm4JGQKhydZFV4XYendB2L2hVrCIRxV2+xi4As
         cfSG2Db005779eybP34iru8N9A2Z7sB3uQNqeb/A23KL7YDX6vosbDhkEG52BP5beYz1
         ID4rGRarECfvm+X91r7fdT5uvi56+XN8r6iM7nb4AxjoYo/NKGEncjXF9zAJFboIgtBI
         jmxyD9tYxcbkySM/MQIiecbraoHHK0WyFwtExxUCWvsWdl9pTEhVBCsNFnLdkf6dgYD2
         WZjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433868; x=1798038668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmTlJvXTBCRHi0tk7dIB/TgPcjNlESRrQaRObW+Rgv8=;
        b=ALWfki1uvFtMBLhFIW9RKv/pTOaB5T3ZHeOykmj3V9vaWd/pcb6HeOTPJavUwGrbT4
         rzEbnufzQ0NmYEg8SB7QK7RYtix89UyldyXj2V/FpMLMPbHjyf9oNvMKcvJCwpVnvJpq
         Vnw7t/X5XdAFy2m4BBCEvxgqElxWj8xvB7Ja6dMQeWfiiBGTtzQmk0Wug4eSuTuJhHm4
         XGj1mhezCHlu51xhkBcsCSN63TXqWHU3JZq2igzYX01HR/PxIPN7aZA1IMDS5jazsRhJ
         rYsVBKJ+c7wHxj1pgE5MI/nz0bjgZM+T3jimoohnO0wyG/aFMFaO2F93jKjf9Mbr6Rjr
         eOtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433868; x=1798038668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmTlJvXTBCRHi0tk7dIB/TgPcjNlESRrQaRObW+Rgv8=;
        b=HSMbgIreXbjsUT/Jknuf+bWcVKKFaVHmUAS2x/epz/Y01kMT1gnUd7utJ+CjZQnM9P
         rTGHU4j0yZMux5Eztu9isH/53FAzjQ1MdG24UD+UM1qtG7VACbE+j+hoB2S+lLDnautJ
         jYyG0dHMtoJqZFlS7ZYU/zczoAgetT0sn5NH6k4cKm391u16ZxcSp6T9QQfCQpcWHbqP
         +GdEGZxQzXxUFqTI492QJF3I+DFO9SQWgSmTkfES6kV7MrekfAHuDjjbbNDka9NzhaHS
         V4wEJRAf1Kyvy9NVanPjpVg8aVXgCTqmIOutgxMQBhE6ET1ZRil+5eAnlc5NZy9+Uz9t
         xXCQ==
X-Gm-Message-State: AB4q+uGInR5ZSMdy4VWJUEzi6MebQoRqZHkQ0v8emNpIWgMa/MyfxtIm
	GcaQ7GPwyv7I7GJ5PVhXkIoYZJ5Q9S9jtIptWLpuUUKM/hDaUv1cmEAGRSsMoCSJ+stq/26MUSv
	YhAjX532kF4FugnxA61Hn9ak6LKB0QgM=
X-Gm-Gg: AZFdTZdw7hdkFtbNAR9Y/iozBhJHD4VUs8YjN+efQpAoucI8nCcczcU5D5fJoQyxxa7
	6I+15lhNDmN57YGEhUCYKNNWwwVc1RzKEr32RIoAWZZw9pbq22tV+ecmB2iWSOaz7YP7ROvSZrf
	PjVi0lEZNuxSuFtvfX1mvXlyAeWO2EgqF+cuJcgUeuZSvw3QpYV13z6HnKyGyp6/120IPTuSHUA
	zErKUULphMbkUBXmePjse9JRbWPcToTX/w3+7dFT9EJFMy2KznDI2BaNzWDAlBBIRaLRyqiRdpi
	NkvPg/pS5nIkRRYE1+89lYKUXoYaWnKLf+49li7VkmiBrxVhiGZD7CT10kv7n25VLAEZqqDNmiK
	s7NFRfOanUfSoAJ8X9lIxaa4w16bVm733GM7zMpdC2u9tScOXWmRx5Ysk3PMNwQr9tLY09A8BIg
	2RxIkE0GlLwQaW3V6W4gBMFmcTXBzgQWXhvdK4xdqIVSkAFYf1uE3xYYEbPRrObiZrWtuiGbJ2s
	wjZ9v8Fqxwq+qD95NSI3s/3XRYB6Q==
X-Received: by 2002:a05:690c:998d:b0:8b5:ecbf:58d0 with SMTP id
 00721157ae682-8b7bf2cb025mr9598207b3.62.1797433867571; Wed, 16 Dec 2026
 07:11:07 -0800 (PST)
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
 <CAEjxPJ4+n0EpcvJxjP67M_xrn2_4YZsu3QaB9Yc3B2yYE6AjPg@mail.gmail.com> <DF5165FD-EF7C-46E6-8DED-AACF0A577CAC@link.cuhk.edu.hk>
In-Reply-To: <DF5165FD-EF7C-46E6-8DED-AACF0A577CAC@link.cuhk.edu.hk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 10:10:56 -0500
X-Gm-Features: Aa3M54rlZDqomlIK3-BrvSmyVGMI0djXuPXj8q_hn25O-VUQ7b8l-0ihjz4dqn4
Message-ID: <CAEjxPJ559dxxoutPJKVJ02E2M5nvV1Ht++2t6wSjbCw-L+-izQ@mail.gmail.com>
Subject: Re: [BUG] libsepol: heap-buffer-overflow read in sepol_node_modify()
 error path
To: "ZHUANG, Zeyang" <zyzhuang@link.cuhk.edu.hk>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "jwcart2@gmail.com" <jwcart2@gmail.com>, 
	"plautrba@redhat.com" <plautrba@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:21=E2=80=AFPM ZHUANG, Zeyang
<zyzhuang@link.cuhk.edu.hk> wrote:
>
> Hi, Thanks for your timely and kind reply!
> As I am not very familiar with this repository, do you mind fixing this i=
ssue? I am also okay to submit a patch. Which one is better?
> Best regards
>
> > On 15 Dec 2026, at 03:02, Stephen Smalley <stephen.smalley.work@gmail.c=
om> wrote:
> >
> > On Mon, Dec 14, 2026 at 8:00=E2=80=AFAM ZHUANG, Zeyang
> > <zyzhuang@link.cuhk.edu.hk> wrote:
> >>
> >> Dear SELinux Maintainers,
> >>
> >> I am a PhD student at The Chinese University of Hong Kong (CUHK). Duri=
ng our recent research, we identified a heap out-of-bounds read in libsepol=
's sepol_node_modify() (as well as two similar sites in libsepol/src/nodes.=
c), where raw 4-byte or 16-byte binary IP address buffers are formatted wit=
h %s on error paths.
> >>
> >> Please find the detailed report, minimal reproduction program, and sug=
gested fix below.
> >>
> >> 1. Affected versions and upstream status
> >> - Reproduced on libsepol 3.4 (malformed error message visible in outpu=
t) and on latest upstream master commit b0e245aae251 (AddressSanitizer repo=
rts a heap-buffer-overflow read).
> >> - Fault sites on master: libsepol/src/nodes.c:327-328 (and the same pa=
ttern at nodes.c:227 and nodes.c:286), libsepol/src/node_record.c:97/104 (a=
llocation of raw address buffers), and libsepol/src/debug.c:65 (vfprintf).
> >>
> >> 2. Summary & Root Cause
> >> sepol_node_key_create() allocates 4 bytes (IPv4) or 16 bytes (IPv6) vi=
a malloc() and fills them with inet_pton-style binary data (node_record.c:9=
7, 104). These buffers are raw binary bytes, not NUL-terminated strings.
> >>
> >> In libsepol/src/nodes.c (lines 301-328), sepol_node_modify() unpacks t=
he key into addr and mask and formats them directly with %s on the err: pat=
h:
> >>
> >>    sepol_node_key_unpack(key, &addr, &mask, &proto); /* raw 4/16-byte =
buffers */
> >>    if (node_from_record(handle, policydb, &node, data) < 0)
> >>        goto err;
> >>    ...
> >> err:
> >>    ERR(handle, "could not load node %s/%s (%s)", addr, mask,
> >>        sepol_node_get_proto_str(proto));
> >>
> >> When none of the 4 (or 16) binary address bytes happens to be zero, ER=
R() -> sepol_msg_default_handler() -> vfprintf() reads past the heap alloca=
tion until it encounters a zero byte in adjacent heap memory. The exact sam=
e pattern is present at nodes.c:227 and nodes.c:286.
> >>
> >> 3. Minimal Reproduction (Public API)
> >>
> >> #include <sepol/sepol.h>
> >> #include <sepol/policydb.h>
> >> #include <sepol/node_record.h>
> >> #include <sepol/context_record.h>
> >> #include <stdio.h>
> >>
> >> int main(void)
> >> {
> >>    sepol_handle_t *h =3D sepol_handle_create();
> >>    sepol_policydb_t *p =3D NULL;
> >>    if (sepol_policydb_create(&p) !=3D 0) return 2;
> >>
> >>    const char *buf =3D "21.22.33.44";
> >>    sepol_node_key_t *key =3D NULL;
> >>    if (sepol_node_key_create(h, buf, buf, 0 /* IP4 */, &key) !=3D 0 ||=
 !key)
> >>        return 2;
> >>
> >>    sepol_node_t *node =3D NULL;
> >>    if (sepol_node_create(h, &node) !=3D 0 || !node) return 2;
> >>    sepol_node_set_addr(h, node, 0, buf);
> >>    sepol_node_set_mask(h, node, 0, buf);
> >>
> >>    sepol_context_t *con =3D NULL;
> >>    if (sepol_context_create(h, &con) =3D=3D 0 && con) {
> >>        sepol_context_set_user(h, con, buf);   /* undefined user trigge=
rs err */
> >>        sepol_context_set_role(h, con, buf);
> >>        sepol_context_set_type(h, con, buf);
> >>        sepol_context_set_mls(h, con, buf);
> >>        sepol_node_set_con(h, node, con);
> >>    }
> >>
> >>    int r =3D sepol_node_modify(h, p, key, node);
> >>    printf("sepol_node_modify returned %d\n", r);
> >>    return 0;
> >> }
> >>
> >> Build and run:
> >>    cc -g -O0 -fsanitize=3Daddress poc.c -lsepol -o poc
> >>    ./poc
> >>
> >> Observed output without ASan (garbage bytes printed from heap over-rea=
d):
> >>    libsepol.context_from_record: user 21.22.33.44 is not defined
> >>    libsepol.context_from_record: could not create context structure
> >>    libsepol.node_from_record: could not create node structure
> >>    libsepol.sepol_node_modify: could not load node !,/!, (ipv4)
> >>    sepol_node_modify returned -1
> >>
> >> Expected error line:
> >>    libsepol.sepol_node_modify: could not load node 21.22.33.44/21.22.3=
3.44 (ipv4)
> >>
> >> 4. AddressSanitizer Report
> >>
> >> =3D=3D9=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address =
0x502000000134
> >> READ of size 5 at 0x502000000134 thread T0
> >>    #0 printf_common(void*, char const*, __va_list_tag*)
> >>    #1 vfprintf
> >>    #2 sepol_msg_default_handler libsepol/src/debug.c:65:2
> >>    #3 sepol_node_modify libsepol/src/nodes.c:336:2
> >>
> >> 0x502000000134 is located 0 bytes after 4-byte region [0x502000000130,=
0x502000000134)
> >> allocated by thread T0 here:
> >>    #0 malloc
> >>    #1 node_alloc_addr libsepol/src/node_record.c:99:14
> >>    #2 sepol_node_key_create libsepol/src/node_record.c:233:6
> >>
> >> 5. Suggested Fix
> >> Convert the raw binary address and mask buffers back to textual form (=
e.g., via inet_ntop() or existing helper functions in node_record.c accordi=
ng to proto) before passing them to ERR(), across all three ERR(... "%s/%s"=
 ...) sites in libsepol/src/nodes.c (lines 227, 286, and 327-328).
> >>
> >> Thank you very much for your time and review.
> >
> > Thanks for the report. Is this something for which you would like to
> > submit a patch (via git send-email to the list), or are you just
> > asking us to fix it?

Fixed via https://github.com/SELinuxProject/selinux/commit/29419ccc64067683=
f371f8ad670efc420d88e49d
