Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751502;
	b=b25PaYWhQYVp9IdvefB/ofkRHzXgmJmgYd1LKynA3dJXGj6FkYaWWZi3bf2RWKYYEid0
	 bj1a3XnaQhLlelWhmcTkGhkpUYp16Zs9KEg+Tylc8+jyDHl/crLToBieOYfZA1jBTPEKS
	 N+qe1o9R0vaW6Q3HNmhYh1mmrwWucrOnQabQQHbV3851A+AWasYzuWDY5kwMprSJI8BsQ
	 dGVjBWJqxGYlYyQjdHp4VPjVwNoA/U+Dag/ppzfsggxm0uPZNEKB6sulIeAokQsGQaAPa
	 7cqVHOd02FFhphrt1bQIQ7R105t+WqE4ZU0MUZICY0w+2cx9aBM5Iz2rTfH1VVX6J2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tlb1l5j8SFUJo3nT8Ct/6TYbH5CPGJyESry9eBbBZpE=;
	b=da9W25PVPxIMajMc9DUoGIv72onfIQb1Jg5hgAs1uRUueipfODeKfIzcOcK85Hn7SePW
	 ER0vVMHV+C6Dn5Bjph+oRK67BfDp78rBmyin7V9XUPSZqNyLntRKwWUMJLv3tSj6kqQmv
	 YSTEhvzn/59WeFqou/8LEtNelr+9rYfO0qGeV9CwhH9tDH8JkaQGoXDv918SPVitBJzmN
	 YQvtyvUxhzDoJ3+jXjP9Vlv6ucgO+AJBkK5FHyB6+oeaNhz4xiFR1CKVPhcs+OLnwvYGp
	 Kll9VfJ/Kqxjg1fmWDhXuIfaCFvUlVlmGO3bckWwfadA6by99LRrgiZhiiCw59UrK5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZFMK7af;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8822606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 17:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8822606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZFMK7af
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da69e7c31so55511d50.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 09:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751501; cv=none;
        d=google.com; s=arc-20260327;
        b=EnyrLp0wr4LSmEwJSsRiEyS77OJUBZlUW05foWmiY0iYy8fOJBaSx/7Xljy10MNNfz
         BBHMiv3M9xPV3vb7OhZzbg8a7PyJvocbAxY2ckgaF0gG41hH5+ISLKAHkd0aqAlBL+DF
         XYg+ElZ4k0zjqqlO6QOdvThfaJE+1E7zS6HMkMxL46gf65691qUwwU1tuNlxAf44hvGy
         mdDDqf1ZN9EskqDb0eQ8oZvWXsvv5XnKWCFZeOrMy/D3AOn1L27HHLAM84mNcB+6ZWiq
         Thdh3uxzp/hrTJZYuHptVnZQlBUpMhg7iHpu7hT7T6to0W2Yl4GJhCmTJVrLzWFWptZt
         7E8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tlb1l5j8SFUJo3nT8Ct/6TYbH5CPGJyESry9eBbBZpE=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=eIHX4XZmncp5JNCtSaihPcWQJjanCk4Xorl3fBrFgBaQPMT7q6K1EaOd3USvuIOVvL
         vX9LCBBGiSM6nU8wEdM1xqqqurN9VWPLUJJbrKrH7jPDIb4Wx7vl0aBst7V27huqxSf7
         sY8WBpyjb2sKkcv6Qw1HcDSc5ub/xxSfYFktfwWQ5CxNpVZ1RbzqIKYS6MSiOj45mGbn
         62SgC263NoHbDkoL3gKNbScbTxx5ksaHz0el8EU3F1afGgZTfbSmaB6FgSKZb+6Hdgda
         1/vuNpti6tMXkf9gDFd0tEuf+mIUDCpYNzGQtnHv9PWbBVRUrbxmmn/npmz4lghvns56
         t9pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751501; x=1797356301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tlb1l5j8SFUJo3nT8Ct/6TYbH5CPGJyESry9eBbBZpE=;
        b=PZFMK7afacF8NGn/nBB4P7N/Cp8tUkROSW0TA0MbI0JwSKLrpNlLtsyxPcVDXyWdmY
         rBkj7Z+SMZbg7XPZlC6Ym5XcWEAx2m3Y3gLgoji1w7ag8qMdjWSS8b+HNwUF8GoMkmDB
         y7iYndqT5//T6+PDsSucinubJVQolfZHTk5ftgMrexb2I2yi84JgoV0oMK0OJweUcrCX
         pVnu7luUACaazTz0MSyR2EK/m6FuL62M1rjPH6zQX+7V+qgFKJKv3eMAQos8pQr9RfK9
         oQz0gvMz/bMeX+bDfRIh5J5fz5CL6B+3NxZ9HZ/umG+aszdQL0V7LNdAit203e1fXZ6H
         aonA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751501; x=1797356301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tlb1l5j8SFUJo3nT8Ct/6TYbH5CPGJyESry9eBbBZpE=;
        b=aNNEeb5cKm204dpDhL3QkYdKfpxAjGIRkkvU6xJ2eKiyrjB2YDKqXs0ulttrUymk2D
         VaWZeh54BDSBRKoW0ncbZvBq4H98obf1mG5DEbYxqS8g1NJ74Fw0MHQxDzwEE6VNZj7z
         737DqfNPrTRSZKxTpsKf4G2Gj08Yna0GvqMNKore8wJacVfX6D8Xf1uchKVeNVMOnTu/
         vQK1Ao+KO61v/2CnrwaFRtH/pY5JqYsbcvWOVuXRxllMgmmFKdvQl0IB6Y2t5+HyHy4r
         a3QErzn8x5jHzWvCDqjKrqlwVVxoSeppzNdBAiG2Ij/TQ0Yn4ghfeK6TyFTFjegHsMUb
         VDrw==
X-Gm-Message-State: AB4q+uFQMB+OfBzN/zXOsBN3ekX6lXuu9eVYnFt1wB4kEuKqzE2wW47A
	1iApioeCbub0zVsTATORX9cgtd2oytqPfNx98HCJwBT6KSeuwrVmGinNcJNGI8S8cSXcJbeCYQi
	VC4yziRx+5a06UFJyd2YDP90k0omOuS0=
X-Gm-Gg: AZFdTZfwkVcHsQuoNwU/JYhD2qRJmEKWWi04eYiKUGa9/xMyM4XTj8svoDx81SZQIA3
	yds3+MuKyCGdQ7frO/FNiTueCpsdTo4TW4oOOTfyLofHZmvbjwyXIPUyxsCesJzg6mzH+iXhg+O
	mcMQAsRjve3J2C6DR6wG+Whcr1ZrJ3XXH2gCDtE866Ab+EfdMBk/maPfalRIhsNCvBnxybaGj8x
	sR02sQY+SRS8kq9z80vgYTNCMnRSAnOrF55ZEHdq6IfJaAbmhUe8i2ldIQI7ViZmBlfZsrER6Ut
	X1C4aKMidDCPGkcPOLpx67iuaLLtI6GjpFRL4MKIAKNtHnQffiyz2q2epmPmakO0ViMNLFP4KYx
	QF+mbQgBL93u0xRAjAFmVtP4pfnGeZsHpJ1Pdy//eaL239OcrK84+HaVtw+S0yJI3tqxBLrnqAV
	BZjROBBTn6Cop1PTCtNPVmXd/fFh5sTxseV9jd3bF77oPYxmvb2QcCa4YfrseloDyAFew4hSnWg
	AXxouI=
X-Received: by 2002:a05:690e:439b:b0:672:a52c:daf3 with SMTP id
 956f58d0204a3-67f725de25fmr4259471d50.102.1796751500562; Tue, 08 Dec 2026
 09:38:20 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com> <20261204222139.1488541-2-vmojzis@redhat.com>
 <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
 <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
 <a44a5b10-634e-43f6-b73c-a424236ac2bd@redhat.com> <CAEjxPJ6AKHBXC9Dhn8zGKg4Fp2nMLFKyBhQDMPr18OEHcu-z-Q@mail.gmail.com>
In-Reply-To: <CAEjxPJ6AKHBXC9Dhn8zGKg4Fp2nMLFKyBhQDMPr18OEHcu-z-Q@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 12:38:09 -0500
X-Gm-Features: Aa3M54ovdZ9B8Co2FnIgt8eWwkuz2MJgmLUhzu6ysF3U74UC7ld4cVktXp4tyo4
Message-ID: <CAEjxPJ4BpjmTD5oRR5Zdsd9=n0+mqz4cpdf+3X=CSn2Rj+PaGQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:38=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Dec 8, 2026 at 11:16=E2=80=AFAM Vit Mojzis <vmojzis@redhat.com> w=
rote:
> >
> >
> >
> > On 12/8/26 14:50, Stephen Smalley wrote:
> > > On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Stephen Smalley
> > > <stephen.smalley.work@gmail.com> wrote:
> > >> On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.co=
m> wrote:
> > >>> is_id_enabled() checks the enabled block's declared bitmap to decid=
e
> > >>> whether a type is available.  That works for types and attributes, =
which
> > >>> may be declared more than once and are made available by any enable=
d
> > >>> declaring block.
> > >>>
> > >>> An alias is different: it cannot be declared more than once, not ev=
en
> > >>> with --multiple-decls, and its declaring block is kept at the end o=
f the
> > >>> scope list.  The only bit the current alias lookup finds in the dec=
lared
> > >>> bitmap belongs to the primary type, set by add_aliases_to_type() wh=
en it
> > >>> passes the primary's value to declare_symbol().  That records the
> > >>> typealias statement as a declaration of its primary, which is wrong=
: it
> > >>> lets a block satisfy its own requirement on the primary type even t=
hough
> > >>> no enabled block declares it.
> > >>>
> > >>> Resolve aliases by checking the last block in the scope list, the
> > >>> pre-5db3451844f4 behavior still used for classes, bools, sensitivit=
ies,
> > >>> and categories.  Also stop recording aliases in the declared bitmap=
 in
> > >>> declare_symbol(), so a typealias statement no longer masquerades as=
 a
> > >>> declaration of the aliased symbol.  symtab_insert() keeps the decla=
ring
> > >>> block behind the blocks that require it, so the last-block rule hol=
ds for
> > >>> the required-before-declared case.
> > >>>
> > >>> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when ena=
bling types")
> > >>> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> > >>> Co-authored-by: DeepSeek V4.1 Flash
> > >> See the alternative patch series from the oss-scanner-provided bug
> > >> fixes related to this bug.
> > > An updated series can be found at:
> > > https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley=
.work@gmail.com/T/#t
> > >
> > > Let me know if that fixes the problems you are seeing; it appears to
> > > pass all tests for me.
> >
> > Yes, it does, thank you!
> >
> > There is one variation of the test, that you proposed, that still fails
> > (a pre-existing issue - also fails on 3.11). I found it accidentally
> > when comparing the new patchset to the one I sent.
> > copy_scope_index() only recognizes an alias when the datum's flavor is
> > TYPE_ALIAS. But checkpolicy leaves a base alias in the shared=E2=80=91v=
alue
> > TYPE_TYPE form (flavor =3D=3D TYPE_TYPE, primary =3D=3D 0, same s.value=
 as its
> > primary) whenever the alias is declared only via typealias and is never
> > itself required before declaration. So it's a really narrow corner case=
.
> >
> > cat > "base.conf" <<'EOF'
> > class file
> > sid kernel
> > class file { read write }
> > type primary_t;
> > type other_t;
> > allow other_t self:file read;
> > optional { require { type missing_t; } typealias primary_t alias alias_=
t; }
> > role role_r;
> > role role_r types { primary_t other_t };
> > user user_u roles role_r;
> > sid kernel user_u:role_r:other_t
> > EOF
> >
> > cat > "req.te" <<'EOF'
> > module req 1.0;
> > require { type alias_t; type other_t; class file write; }
> > allow alias_t other_t:file write;
> > EOF
> >
> > $ checkmodule -o base.mod base.conf
> > $ checkmodule -m -o req.mod req.te
> > $ semodule_package -o base.pp -m base.mod
> > $ semodule_package -o req.pp -m req.mod
> > $ semodule_link -o linked.bin base.pp req.pp
> >
> > Expected: semodule_link should fail with "req's global requirements wer=
e
> > not met: type/attribute alias_t", because the only block declaring
> > alias_t is disabled by its unmet requirement.
> > The optional form is wrong the same way: req.te with "optional { requir=
e
> > { type alias_t; } allow alias_t other_t:file write; }" links and expand=
s
> > to "allow primary_t other_t:file { write }" instead of dropping the blo=
ck.
>
> Thanks, I'll look into that; also see my other just-posted patch which
> fixes yet another corner case (but maybe not this one).

Ah, I needed to re-link checkmodule and rebuild the module again, but
with this patch:
https://lore.kernel.org/selinux/20261208164252.26358-2-stephen.smalley.work=
@gmail.com/T/#u
it does seem to be fixed as well.
