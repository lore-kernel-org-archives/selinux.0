Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796948282;
	b=WsmT+O1I6DxI0G4z+1Pjyf+tmrEtwatvpXl2QLysCLlvPZ18oE4j30Bl4C9nSTqBmtPK
	 UYY3F50ugbZu5TalTCmMQuGQzz4MCNh3VY0R/K34lnoc+iNWsKG8YY2ubQM1E5wiuavF2
	 c/FobZu0Lq4T7/y1mIbm/7rfEJO5RXoTzvLLdZ9iU03fo7ENgXG16yzW6Q+5JjXuAdXb/
	 uZlqxXsU96YmOIYg2FANWBGLYuE2P3i7ZKZ1wsT2gAyV6vaf6lzJnHQORXQmhpVVsOZkm
	 9ve3KNij9b0bF3hE4WGnogBcSXDEQ3UvVRW6TBtlEprQBO7uTsNkuRaj0oeuo/TYUww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hxDyeoEFXuwqMls9I3qpMchFsZstXTGay8GHefVATY0=;
	b=XjEAVUzOyFq7+HzQZOqhU6GHLteZUpUhtT7Hv1cL0p2wMbcvXYkSm22EO/YcGM5BB07S
	 VPbCyRk8IeEj3H1WUx6R1WqU3DY8vVNyz1yz20D5oQXY70EYAOD+mvbcSO/MUZAp7eAKy
	 uL/nJraT9eJWGu/HernmMWjHOa8Sf3iMwn+zpvKgw8S5kW0g8P1XdLF56+e/UsA9z4Y3D
	 THI1BjSHZbzA1Cu9Y2LbFNwxNLmbx4WJbIl8ZZbcL1GuPRFQVanpebnj9L8QXqPGaLLYf
	 TOblIsyTA8JSukUeJJv6ruvAdpz+aVyQD0vHDR+W/oqPq6S/J8/zo7u4FggB+ltvi2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QrO+UjLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBAC606A32D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 00:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QrO+UjLK
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so235080a91.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:18:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796948281; cv=none;
        d=google.com; s=arc-20260327;
        b=OIapzfgOi9GiV5KL448lYICmazHsxgHeAv9LoSmz5MH6884CT2u+GJiaLjwNUX7dmy
         xafN+0tDTE5Xxve8yBlsxwg9+Me6xVMTOwhGDzddeUdJqZeK6EHG6Vg2iyClMVLoPpE+
         mF/824s4D0KT773vPkh3ZUoY0QZbR2MfiUtnsALj0GsBQw/756cAaG+Ur+rY0oPJtwe1
         52ilssQI7sG52WPBU9cNbe6FlwxGFM4CExdB3mlUI57kAMMvbyS+AU9sG6xAGxC7pIJR
         RvXZk7L+BpaRLJjEpvjVn6/fHd0mMotXXACWZ6hj8jWbHDPUfobDZi7mVPaiKu4IIrop
         3odA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hxDyeoEFXuwqMls9I3qpMchFsZstXTGay8GHefVATY0=;
        fh=qguewOn+O8w9o9JzJv6wc7ysRCp9mgdrTRef7g8k3PE=;
        b=k4bMT9o+7mKEDBBDafzpv1LOGQTjZHvvs+YSP3QeGquhxEKB8euz0z5kjkHInhDpw1
         YzJCLXg5hhWlFIkINCY+sS8gBb39FcwdFlcrl9MDi6ODuxKjioT/8c1KaLtis0OYOeOk
         y82YweiowngnOKDzURWQXaHaQzY8avO2z6VRBbS4cUq2MaFn6hlhmdILHPpSts1kuyxs
         4nKqcoW3otSQFG74Glb8g4WFJO/2O/wdkKbC7p/+vesxMSIIB1fPAGiPToRVmOTqVLFO
         923Ea/emRgGhJEqLm8SfIFkfdC+hyanfE6AN9nTs1VDSwppUzKy3601EdXHYthoderOx
         mF1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796948281; x=1797553081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxDyeoEFXuwqMls9I3qpMchFsZstXTGay8GHefVATY0=;
        b=QrO+UjLKlAnU8GsdwcRRF/wAqezC5qxK/DHuCUHcZbupl8YkNNltIb7KmQhrjkSK8/
         8+cNJUq1K7ACmIjo6ICz85B0nX3PqyWU21TL/JCaoyQFsDxKQk6hsWD4Jcrfi/IWt22U
         P3BLm6d6LTN2Mlet+7svg9nKkntvcu0zVf1Y0n6cDmUslTtpPJahEG7TYA0jCp82/uwy
         3qh9acSRc1ObYWAUliaXukQwfrov2V4uPoh9W5P1k8Lv4KtibuDzoJK8mwHUlNja58mv
         ZeL+34xp8DhR7rKOtQIQdzGHyYzYvhgiUzXRG4vm3ffuSV5wb9EpRgEIrkHf1m0LyMy0
         QBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948281; x=1797553081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxDyeoEFXuwqMls9I3qpMchFsZstXTGay8GHefVATY0=;
        b=PzAsLvhMUPX4klgQ2Kg0zaU19UBjDW0OuKMLMdyHwQBvlnUUbP2S85HnkD67YmTspJ
         imBJ1k7YorN2O/wfVlIM9GE99CqhC8ewVBmD3fortmEDweAAXgrD1jDE3e6Zqr//xLn+
         ATF9lgWHjCJG8u/egmwWSKQKL22DT8RPjiASeRJmiETs5jWds5zJwk01k+14O4fSbsqB
         OL6ejDTS/I4M27utdQaxzLbjWYYjdIoe+lNLVaqoPsq8/J3qiZuLtMzgfyjQSutvWkuK
         kodMPyc5A4ilhDme4Yr9uYx6wucMEstzmoaNhyN3H2K6iKgdZ42MRIGwucjd16kc3bzD
         QuLA==
X-Forwarded-Encrypted: i=1; AL+hErH1vvYMIeeu0d58KpeAbNqNnhur38H0LeD2HGjOEmNQcbG6vwJ3kYOnnCSRRkvNamhTCp20iIq/@vger.kernel.org
X-Gm-Message-State: AB4q+uEkkCM2rk8vwUlGFft2C/x5a0iHKEkX8fQfd7Fxhc8YIH3OfG14
	y6U4OUo9BMrxLyxG4QrE20Mu5L4vnp0q5X+QPwbSDG9lNDjxU8F0+hTjJ+DnZ72sCqldZPLc1oB
	2Hwzk5IDa66yzIydZzmg0kC7gMGXxadXp930y9neq
X-Gm-Gg: AZFdTZcPaUPR94Nywrmur6CksfzsJcBOQzma70aLlsaWveR8C43G2F0oUGNofZcFZQP
	qUw813Lp4TpKwPZWwuJs4fJwofcSDHFSUOvGWe/EkfYnJJE5kZJQbRftXW9DJElBc/vk41qVXO+
	+xpL2YHv/LxmPqpg8hrDI0xGRJzl1YC0yDvVg3ox9bxsJZfAhiJK2tLOrtbzgvqA7G8JG5An3UP
	li9mUbi1NkldgKPr2NFcVvceigahmZok0kffBKCENeGJRMyJUseinsj2TWMA2L47La85NAra/9C
	6LMz+tHx5AdxHgTG3L6iP7M/8QEiE6TVhx1SrI79eUiMZwLPinngJvwstI6zw5L7AaiRE3XCiIj
	5zcpGlre4+8mAkSkESMnZfG0VFkysWWG94YsNTQIrY57jsiWAYHnn742WEHn2pqr10inc
X-Received: by 2002:a17:90b:1c02:b0:3b1:bdc8:c32b with SMTP id
 98e67ed59e1d1-3b8ba8089eemr650923a91.53.1796948280711; Thu, 10 Dec 2026
 16:18:00 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260902220150.18586-1-casey@schaufler-ca.com>
 <2cbf5103ef61858be287b4320a02dd15@paul-moore.com> <72852dad-f35c-4fb3-9205-040c0560a723@schaufler-ca.com>
In-Reply-To: <72852dad-f35c-4fb3-9205-040c0560a723@schaufler-ca.com>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 10 Dec 2026 19:17:48 -0500
X-Gm-Features: Aa3M54oc4LQYRByjOVtwxlRTfR9PAyhx61p_7_O-m5PJI6wbMofi1GBji5ImLx4
Message-ID: <CAHC9VhRrdGecz68ehS2Cv8XA08YTPEaU0NDevA9q1-hWoUuZHQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Change skb secmarks to x-array indexes
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: linux-security-module@vger.kernel.org, pablo@netfilter.org, fw@strlen.de, 
	phil@nwl.cc, linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, jmorris@namei.org, serge@hallyn.com, 
	keescook@chromium.org, john.johansen@canonical.com, 
	penguin-kernel@i-love.sakura.ne.jp, stephen.smalley.work@gmail.com, 
	selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:00=E2=80=AFPM Casey Schaufler <casey@schaufler-ca=
.com> wrote:
> On 12/9/2026 5:27 PM, Paul Moore wrote:
> > On Sep  2, 2026 Casey Schaufler <casey@schaufler-ca.com> wrote:
> >> When security secmarks were added to the Linux network stack there was
> >> only one Linux Security Module (LSM), SELinux.  SELinux already used t=
he
> >> concept of a security ID (secid) as the representation of the security
> >> information about a system subject (active entity) or object (passive
> >> entity). Adding a container for a secid, the secmark, to the sk_buff
> >> structure allowed for efficient transmission of the SELinux secid for
> >> socket based access controls.
> >>
> >> Subsequent LSMs have chosen to represent security information more
> >> directly. Smack and AppArmor use pointers to structures containing
> >> relevant information. Alas, these pointers do not fit in the u32 secma=
rk
> >> on most modern architectures. These LSMs are required to provide a sec=
id
> >> mapping to use secmarks.
> >>
> >> Even with all LSMs that use secmarks having a secid to reference the
> >> security information the mechanism is imperfect. A system that wants
> >> to use multiple LSMs that use secmarks is constrained by the size
> >> of the secmark. There is no rational way to fit multiple secids in a
> >> secmark. While it would be possible to allow one LSM to use the secmar=
k
> >> and any others to be told it is unavailable, this has been deemed an
> >> unacceptable limitation.
> >>
> >> There is a lsm_prop structure available that contains security informa=
tion
> >> for any LSM that maintains it. The secmark cannot, unfortunately,
> >> contain one. Instead, an x-array of lsm_prop structures is maintained,
> >> and the index (secxa) is used in the secmark instead of the single LSM
> >> restricted secid.
> >>
> >> Uses of security_secctx_to_secid() have been changed to
> >> security_secctx_to_lsmprop() in the netfilter and iptables code.
> >> The security_secmark_relabel_packet() function has been updated to acc=
ept
> >> an lsm_prop pointer rather than a secid.
> >> To support multiple LSMs using a secmark it is necessary to re-evaluat=
e
> >> which lsm_prop structure represents the current security information
> >> at each step where the secmark can be set. Smack sets the secmark for
> >> every packet.  Netfilter, used by SELinux, Smack and AppArmor, will se=
t
> >> the secmark on selected packets at a later time. If Smack and AppArmor
> >> are active on a system Smack will set the secmark initially, and AppAr=
mor
> >> may reset it by netfilter rule.
> >>
> >> v2: Address issues raised by Sashiko
> >>  - Configuration option insufficiencies
> >>  - Locking issues
> >>
> >> https://github.com/cschaufler/lsm-stacking#secmark-xa-7.2-rc7-v2
> >>
> >> Casey Schaufler (7):
> >>   net, smack: Create a function to set secmarks
> >>   LSM: Implement x array functions for secmarks
> >>   LSM: Two hooks for manipulating struct lsm_prop
> >>   SELinux: hooks for secctx_to_lsmprop and update_lsmprop
> >>   Smack: hooks for secctx_to_lsmprop and update_lsmprop
> >>   Apparmor: hooks for secctx_to_lsmprop and update_lsmprop
> >>   net, lsm: Change skb secmarks to x-array indexes
> >>
> >>  include/linux/lsm_hook_defs.h     |   6 +-
> >>  include/linux/lsm_secxa.h         |  33 ++++++++
> >>  include/linux/security.h          |  20 ++++-
> >>  net/netfilter/nfnetlink_queue.c   |  12 ++-
> >>  net/netfilter/nft_meta.c          |  20 +++--
> >>  net/netfilter/xt_CONNSECMARK.c    |   3 +-
> >>  net/netfilter/xt_SECMARK.c        |  19 +++--
> >>  security/Makefile                 |   1 +
> >>  security/apparmor/include/secid.h |   4 +
> >>  security/apparmor/lsm.c           |   2 +
> >>  security/apparmor/net.c           |   8 +-
> >>  security/apparmor/secid.c         |  21 +++++
> >>  security/lsm_secxa.c              | 127 +++++++++++++++++++++++++++++=
+
> >>  security/security.c               |  38 ++++++++-
> >>  security/selinux/hooks.c          |  87 +++++++++++++++++---
> >>  security/smack/smack_lsm.c        |  43 +++++++++-
> >>  security/smack/smack_netfilter.c  |  11 ++-
> >>  17 files changed, 417 insertions(+), 38 deletions(-)
> >>  create mode 100644 include/linux/lsm_secxa.h
> >>  create mode 100644 security/lsm_secxa.c
> >>
> >> --
> >> 2.54.0
> > I probably did a poor job explaining myself when we've talked about thi=
s
> > in the past, but I've always envisioned this as a more generic mechanis=
m
> > rather than something dedicated to just secmarks.
>
> The secxa mechanisms I've presented will work for UDS and other secid
> constrained mechanisms as well. OK, netlabel will continue to haunt us
> because of the CIPSO/CALIPSO packet labeling requirements, but otherwise
> secxa should extend just fine.

Unless I missed something, the secxa mechanism as proposed in this
patchset uses the xarray mechanism to hold a lsm_prop struct, I
believe we want it to hold a generic security blob just like the 'void
*security' fields in many kernel data structures.  While the lsm_prop
struct does support LSM properties, e.g. secid vs secctx vs something
else, for multiple LSMs, it doesn't really have provisions for
additional state, labels, etc.  As an example, compare Smack's
lsm_prop_smack struct vs Smack's inode_smack struct; you can something
similar with SELinux and the lsm_prop_selinux and
inode_security_struct structs.

The goal should be to have a mechanism that would allow us to have a
security blob attached to a sk_buff, just as we have a security blob
attached to an inode.

> > As we all know, the
> > netdev folks are very strongly against adding a security blob pointer t=
o
> > the sk_buff struct, which bring a number of challenges not only for LSM
> > stacking, but even traditional single-LSM use cases that rely heavily o=
n
> > explicit packet labeling.  My thinking was that we could allocate and
> > manage a security blob for packets, just as we do for other kernel
> > entities, but instead of linking it directly to the sk_buff via a void
> > pointer, we would like to the sk_buff via an xarray index that we would
> > store in the existing secmark field.
>
> This is what secxa does. Alas, the lifecycle of a secmark resembles the
> lifecycle of a secid more than that of an ip packet. There is no way to
> determine in the LSM infrastructure when the secmark is no longer used.
> There is no security_release_secmark(), nor, as you've pointed out, likel=
y
> to ever be one.

If we go down the xarray route, this is more than just secmarks (see
above).  While a secmark would be something that would need to be
located in the LSM's sk_buff state, there is the potential for much
more than just a secmark; at the absolute least SELinux would want to
store both a secmark and a network peer label in it's per-skb LSM
state.

> > but I'm somewhat hopeful we could follow
> > in the skb_ext footsteps as I believe both behave similarly.  In fact,
> > it may be worth checking to see if netdev is now open to the idea of
> > using a skb_ext entry as a security blob; they haven't been willing to
> > do that in the past, but it has been a few years, maybe things are
> > different now?  We may be able to sweeten the deal by offering to hand
> > the secmark's 32-bits back over to them in trade (assuming we are able
> > to make secmarks work inside the new skb_ext security blob idea).
>
> I have very little interest in spending another painfully long review cyc=
le
> on the unrealistic possibility that netdev might have changed their attit=
ude
> just because time has passed, and they may have forgotten why they reject=
ed
> the option back then.

For those who might not remember, the skb extension rejection wasn't
based on anything tangible, it was more of a "we may need all of the
skb_ext slots for some unknown thing in the future" type of rejection.

However, if you don't want to spend time on that discussion, I get it
(I was the one who did it in the first place), feel free to go ahead
with an xarray based approach.  However, please understand I'm not
really interested in the xarray storing a lsm_prop struct until you
convince me that it is *impossible* to have the xarray store a general
security blob.

> > I don't think the LSM framework code would be too awful.  I imagine one
> > would need a security/lsm_skb.c file implementing these four basic
> > functions (and probably some additional fluff):
>
> These functions assume that netdev has suddenly decided that LSM hooks in
> the network stack are acceptable.

Previous discussions with netdev has indicated that LSM hooks in the
network stack are acceptable, the issue has primarily been around
space in the sk_buff struct.  Now, I don't think they are going to
wants hooks scattered carelessly in the stack, but I believe if we
explain what we are trying to accomplish (store an xarray index in
sk_buff->secmark which we can use to reference a security blob) I
think we can find a way to get the minimum necessary hooks in the key
places in the sk_buff's lifecycle.

> They also do not address the case where
> Smack assigns a secmark and SELinux adds its information in netfilter.
> That's the tricky bit.

I think you are misunderstanding how the SELinux packet level access
controls work.

SELinux assigns secmarks to packets using the normal network stack
netfiler/nft mechanisms, just as Smack does.  Where SELinux differs is
that it doesn't intermingle secmarks with other labeling mechanisms,
e.g. CIPSO.  In the case of SELinux, network peer labels are not
stored in a skb (there is no place to put them currently), instead
they are generated as needed using the packet's own information, e.g.
CIPSO/CALIPSO/IPsec.

> > /**
> >  * security_skb_alloc_blob - allocate a packet's security blob
> >  * @skb: the packet
> >  * @gfp: allocation flags
> >  *
> >  * Ensure that @skb has a security blob allocated and assigned to it,
> >  * if a blob has already been assigned to the packet it will remain
> >  * unchanged.
> >  *
> >  * Return: Returns 0 if successful or a blob was already assigned,
> >  *         otherwise a negative error code is returned.
> >  */
> > int security_skb_alloc_blob(struct sk_buff *skb, gfp_t gfp);
> >
> > /**
> >  * security_skb_free_blob - free a packet's security blob
> >  * @skb: the packet
> >  *
> >  * Free a packet's security blob and release any associated LSM state.
> >  */
> > void security_skb_free_blob(struct sk_buff *skb)
> >
> > /**
> >  * security_skb_clone_blob - clone a packet's security blob
> >  * @dst: destination packet
> >  * @src: source packet
> >  * @gfp: allocation flags
> >  *
> >  * Clone the security blob in @src to @dst.
> >  *
> >  * Return: Returns 0 if successful, otherwise a negative error code is
> >  *         returned.
> >  */
> > int security_skb_clone_blob(struct sk_buff *dst, struct sk_buff *src,
> >                             gfp_t gfp);
> >
> > /**
> >  * security_skb_get_blob - get a LSM's share of a packet's security blo=
b
> >  * @skb: the packet
> >  * @lsm_id: the LSM
> >  *
> >  * Looks up the security blob associated with @skb and return a pointer
> >  * to the start of the buffer assigned to the LSM specified by @lsm_id.
> >  *
> >  * Return: Pointer to the security blob buffer assigned to @lsm_id, NUL=
L
> >  *         on error.
> >  */
> > void *security_skb_get_blob(struct sk_buff *skb, int lsm_id);
> >
> > ... beyond that, I would expect that individual LSMs would interoperate
> > with the new skb security blobs similar to how they interoperate with
> > other security blobs today.  The only significant difference is that
> > instead of fetching the blob via adding an offset to a void security
> > pointer, they would fetch the blob via a call to security_skb_get_blob(=
).
>
> That's a complete re-architecture of how LSMs deal with networking.

I disagree.  The concepts remain the same, it's only where the data is
stored that changes, and even that is minor.  As an example, we move
from:

  struct smack_known *smack_from_skb(struct sk_buff *skb)
  {
    if (skb =3D=3D NULL || skb->secmark =3D=3D 0)
      return NULL;

    return smack_from_secid(skb->secmark);
  }

... to:

  struct smack_known *smack_from_skb(struct sk_buff *skb)
  {
    struct skbuff_smack *skbs;

    if (skb =3D=3D NULL)
      return NULL;

    skbs =3D security_skb_get_blob(skb, LSM_ID_SMACK);
    if (skbs =3D=3D NULL || skbs->secmark =3D=3D 0)
      return NULL;

    return smack_from_secid(skbs->secmark);
  }

While a LSM could of course leverage the sk_buff security blob for
other things, there is not requirement to do so, the only requirement
is that the LSMs which currently leverage secmarks change their code
similarly to what has been done above.

> I have been working hard to create solutions that are viable in the exist=
ing
> reality.

Last I checked we all have.

> I have been listening really, really hard to the constraints and
> suggestions you've been making. I believe that what I've presented here i=
s
> *exactly* what you suggested the last time around, and it has not been ea=
sy.
>
> I have created code that (seems to) work. I had hoped for a review of tha=
t code,
> and instead gotten a suggested set of pseudo code that we all know won't =
fly.
> Can I at least get a serious review of what I submitted? I understand tha=
t it
> doesn't look like what you might have expected, but there are reasons for=
 how
> it was done, that I've tried to explain in the commit message.

Perhaps I didn't explain myself well, perhaps you didn't understand,
or perhaps you heard what you wanted to hear; I don't know.  What I do
know is that a limited lsm_prop based approach is neither interesting
or what I've been suggesting.  However, a general security blob is
very interesting as it would let us treat a sk_buff like many other
kernel objects, it would let us treat packets as if we had
"skb->security".

> Or, if it comes down to that you just don't want a general stacking solut=
ion maybe
> you should say that, out loud, in public.

Just stop Casey, that's not the case and you know it.  If anything,
the security blob approach I've been advocating for is far more
general than what you've proposed.

> DISCLAIMER: Beckerovka assisted in this response.

Next time leave the drinking until after you've written your responses.

--=20
paul-moore.com
