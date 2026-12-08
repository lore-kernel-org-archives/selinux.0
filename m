Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746668;
	b=hSKj50Bkx0UbGghO5fNikkHYx7xNkl8Och4V298oCNnJ6l/w4Q0u1BQ4xX9VL+JPDf7G
	 wRO2kCApUgnEjIVuzdDL2dFuVuFDJfap9rikWGNkXRrrU6om97R1ROPZ9w4XVGfd9vkZ+
	 nZCtV+bxH6tkX1O2oBqurferUE/jE1Qs1QlG1UBEdPpEB60lln7WzP0VIeNXF2ia07s9c
	 BulD/Xgn2hwlTg3OwrpgKQQU1ptjWH1+sE322I37+2/d6C+fdZsQcL4YnN6xCUMqI8Ouq
	 2eXislVtJzCa3lXKFXE6sdP7usPtt/VAgBBaYQIOJjRjP91ygmI4Igj2xhsGK6L0H3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746668;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=JxW4jDXJCUKNe5HEOVnH4PDDkv2rNcdRSST7StgRCQ4=;
	b=lC5EEmsMeRBccrbOxSbNJw0IVrjLOY4SdYVVuk2+Z58KzqShAKGcw598hLnuDHvg1zGb
	 3Qj5I/Wa5Dan5AL7yT+aCX62IR9vCNnbPcQayglbD2DR+eyiWjdUQG7Toez/JHM/4OGOi
	 CfknZLNs3K7OcubZ9rf0Wd1hqGMYuLCzNtzh/ujwhHwXWQOZpi/BRKXIsIp+CxUwIk0QK
	 9Q3pxKH5jcbdKChNdIDwi46nnEcwRv3FQvgNytXFnzySwExzb6LWk7Qm2GvUi/QUIemzj
	 tBNngMcoE4okCipZVGGLR+N5Ykos9zR9L3rLj0eOfWVrrN2XDJh0pY9JZ+N375+LdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b1LAlT+b;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70151606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 16:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70151606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b1LAlT+b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796746658;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JxW4jDXJCUKNe5HEOVnH4PDDkv2rNcdRSST7StgRCQ4=;
	b=b1LAlT+bXVAQj+7XnLt3J+74UifW84PvAhzy0Ktt3oNjvZqC/0jBqk25AKsMW8950CSuHw
	A9PCTllBWs6nNMjxpDZH8UjAXBYKanpBSCRXLbrz10LQNWo/w15b0dz1cKPF7Q67YgRqcA
	opTLawwi6Y89a15B4nZdZCxfmuBZ45o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-ll_4LzzLOPq111z3p5HgGA-1; Tue,
 8 Dec 2026 16:17:16 +0000
X-MC-Unique: ll_4LzzLOPq111z3p5HgGA-1
X-Mimecast-MFC-AGG-ID: ll_4LzzLOPq111z3p5HgGA_1796746632
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EDC94196C99A;
	Tue,  8 Dec 2026 16:17:11 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 92C7D2F1;
	Tue,  8 Dec 2026 16:17:10 +0000 (UTC)
From: Petr Lautrbach <lautrbach@redhat.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, Vit Mojzis
 <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
In-Reply-To: <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com>
 <20261204222139.1488541-2-vmojzis@redhat.com>
 <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
 <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
Date: Tue, 08 Dec 2026 17:17:07 +0100
Message-ID: <pjda4mfvjb0.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Stephen Smalley <stephen.smalley.work@gmail.com> writes:

> On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Stephen Smalley
> <stephen.smalley.work@gmail.com> wrote:
>>
>> On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com> w=
rote:
>> >
>> > is_id_enabled() checks the enabled block's declared bitmap to decide
>> > whether a type is available.  That works for types and attributes, whi=
ch
>> > may be declared more than once and are made available by any enabled
>> > declaring block.
>> >
>> > An alias is different: it cannot be declared more than once, not even
>> > with --multiple-decls, and its declaring block is kept at the end of t=
he
>> > scope list.  The only bit the current alias lookup finds in the declar=
ed
>> > bitmap belongs to the primary type, set by add_aliases_to_type() when =
it
>> > passes the primary's value to declare_symbol().  That records the
>> > typealias statement as a declaration of its primary, which is wrong: it
>> > lets a block satisfy its own requirement on the primary type even thou=
gh
>> > no enabled block declares it.
>> >
>> > Resolve aliases by checking the last block in the scope list, the
>> > pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
>> > and categories.  Also stop recording aliases in the declared bitmap in
>> > declare_symbol(), so a typealias statement no longer masquerades as a
>> > declaration of the aliased symbol.  symtab_insert() keeps the declaring
>> > block behind the blocks that require it, so the last-block rule holds =
for
>> > the required-before-declared case.
>> >
>> > Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabli=
ng types")
>> > Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
>> > Co-authored-by: DeepSeek V4.1 Flash
>>
>> See the alternative patch series from the oss-scanner-provided bug
>> fixes related to this bug.
>
> An updated series can be found at:
> https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley.wor=
k@gmail.com/T/#t
>
> Let me know if that fixes the problems you are seeing; it appears to
> pass all tests for me.

I can confirm that the
https://patchwork.kernel.org/project/selinux/list/?series=3D1235704 series
fixes building of fedora-selinux/selinux-policy from sources, or from
src.rpm


