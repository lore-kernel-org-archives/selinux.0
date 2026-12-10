Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866036;
	b=vWYBHLOrCzci2oTRZfvrDuAKS2adkCV1RWif9fZCrPsMUDw810tVNWZRxuEiHqZjPLQo
	 W4P1fSuhSPWZ99IXMcOjkOf1iM+un50OMjcg1/2nzVWoNPzrVdh03RN2XnDXJLpVEP5fn
	 UONV3t6eAMS3WpS1mejIdMWhX3wysXbrk4++vNxCX253vukfl9mKAVKQa6lhR9CVyGPWe
	 DTVvqjbyIZIIPEW0OFw1U764m9NF9V0sVAk0Tjr3+9DE7c5Yet7hDtCZ53e6zMaby0Gbb
	 JggDOpalvNoxokeXP1RQxQAek/zmOOYOQlZkPt2s2AQVdaQLPw1eyk95QZ2IX01777Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
	b=QP12XVaHe6y4EfgJd3fjfhoSo/d/DfBDRNnQscvmiUik16XhlLu7Nu/x0TdWEu/t1DaI
	 Xdx8DvBuDvt7na1Kvx26eKJkUJ8KtPZpNfyM3bBqdfHN1herXXP9MVsPxhnghkXOwnHId
	 Iv/9IQtxBbcfjAIb6A7GIQVXQl6rSmEC7pWeFsoctgM/E7yoHrg6Z+O3plV5UccTXIIDZ
	 h88qxErlIlhPs9Yt/62ma2T4t1rVoNhGZcfkGQY+afAz1D8beIejSnR8l5nqD3rt6lWrZ
	 mKsqSHy3HPeX27geXQDS+BY82IILabT+Hj8hOBndikeORZLZbDRQ19TSBOsyU5/PZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PzPs1hnd;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FACF606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 01:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FACF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PzPs1hnd
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d6deecef6so15354501cf.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 17:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796866034; x=1797470834; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
        b=PzPs1hnde3O30i/7t7GFtGK7jYmGV4y8rVvc7TOoyKLgZEY70mFVgGnbqXpvXDEdDu
         LF2tGg7i1PSIDVvj0eiJAQ+y5D1lOQB8wYfaDrsbTPCJe7TfAOUARG0FJd6bdz+20pDJ
         Y1bx3PfnzepEnF7j1QOjNDAg+LWi+2F+GCj//o019RrarDhaJd4916MRDt07Ftdw2cVR
         bTh4PUp0dWhST+LiGylsx6pjbZ52EMI9O26XJkKzsWMNH+ICyMwQjsKDMX8iPpIR7qEo
         SSfVi2aD8GnQnRWPJVmmQl6yYf3PKV9astCRr/uW603h/Za5p6+oKTD7dXClbURSoZBl
         5NZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866034; x=1797470834;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMbaAPspLGfMOqXB8QGbfepLr1UIhxHj6cRC+3eXx0E=;
        b=dg7/fv29npF+2ST6oh269a0YEZQWZqF50dIWyg2/TSRydMJOM7bXUWbbjdEsbk91zt
         ho5r9Ay9wxxyTcozFN/k4EyZB5uTFGhtrpKcbbb0xQxn54+xWoU+afljomPr2sXLq9xu
         eIxvE0IpNZaf21aQohH7gjilDuGQuePCAI/dPMh6hzLH8PZ1CBzTB7PHP3HL/Nsj0mJW
         JChbyh56riEdktVDV+Pu3f5gFEOOgL3CFq8MMySH5qLCvxSmU2q3+XGkzAnl5Ti8+YLV
         g3iWl8HsHnsAhRY1kARUhgjaZsEoSfKyD/9TAZxjMRAE6/ux/V97+mdoeXIoaYNjUJuc
         UveQ==
X-Forwarded-Encrypted: i=1; AL+hErEAHdS/S+loln5EJ3qxuqbL23hLcxrELvqi79jy5RS7ZAig8jpvjs01b7o7gLzZLjbHq08qCYY8@vger.kernel.org
X-Gm-Message-State: APuU4Z/geBuJ7g3iUKV0j1qAOKcPfrFemP74qECzicEvI51tBBYEK4aI
	xAE1xRTkB1keVX++L0yaLbcQkln57RCo35JMVJsl4E1p6F035ZC0tdfidPlpCNgXjQ==
X-Gm-Gg: AZFdTZe7P9swIyTViXqVjXHSYG30wYbAWPR59apzkhu9QDbuf898fjfMBkBxNsk7O/n
	6F3GZndfrr0uKvAn2QuXLcS2vntHeoW2KHCiyt0WbL+ugS6IUng80ipa60HAzmzO7oKDrgUZB4h
	tIOgNsBgOE28RDVPLI56d7Fv2iMeokOg8OLVnLAFSEix84E2VislbH8N4ENJ4Itf/HzW4feGtBm
	r9kJaciNTjtdkveQaChjw2tNAxI4Mb8MxPL/03Cay0nhWV7AYuQKsmAuw9iIWcznqz+m2eARxUj
	TN028iNvpRpM/7P+rlBPBqR8PNYa77q9d5zHX90tK9tw9aenk47/jrivAdNVNYkV6GiR9hEiPMo
	KCi1sOuD/oJT5b7Xuj9z6N2JVPceiF2Naq/kFmz7Fa0Ns+skZi/N9Gt9txpEtvZhYsC0Q3ymJa8
	fPiDYEWYP8FvMG7L7ojdpAL+cYmVB5vH+DcfCesLqarmYepZY4+lhxi2Sp5T02BAR1gCPnUKmMN
	iM1Seb7apDi/kv9SFfBQ2hiaS1CxhSp0is+dTJ1MSpiwEaDj/fnTppf+Btd8i/5iKuib0avI+pn
	gJ8aeoQTpJjK2jQM9RUo2xYDv81QK8qXlyd54A/VLhmZKo2vEPzv2ZypeqMor2GBMNu6n1WHUFj
	6a4qsKBMvraL47KNCvbL1hxPbN0rFBQ==
X-Received: by 2002:a05:622a:2a12:b0:54b:8145:dd3f with SMTP id d75a77b69052e-55e7d9bb8e5mr63618561cf.17.1796866034104;
        Wed, 09 Dec 2026 17:27:14 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c41f1c1sm35085111cf.9.2026.12.09.17.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:27:13 -0800 (PST)
Date: Wed, 09 Dec 2026 20:27:12 -0500
Message-ID: <2cbf5103ef61858be287b4320a02dd15@paul-moore.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: Casey Schaufler <casey@schaufler-ca.com>, casey@schaufler-ca.com, linux-security-module@vger.kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc
Cc: linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, jmorris@namei.org, serge@hallyn.com, keescook@chromium.org, john.johansen@canonical.com, penguin-kernel@i-love.sakura.ne.jp, stephen.smalley.work@gmail.com, selinux@vger.kernel.org
Subject: Re: [PATCH v2 0/7] Change skb secmarks to x-array indexes
References: <20260902220150.18586-1-casey@schaufler-ca.com>
In-Reply-To: <20260902220150.18586-1-casey@schaufler-ca.com>

On Sep  2, 2026 Casey Schaufler <casey@schaufler-ca.com> wrote:
> 
> When security secmarks were added to the Linux network stack there was
> only one Linux Security Module (LSM), SELinux.  SELinux already used the
> concept of a security ID (secid) as the representation of the security
> information about a system subject (active entity) or object (passive
> entity). Adding a container for a secid, the secmark, to the sk_buff
> structure allowed for efficient transmission of the SELinux secid for
> socket based access controls.
> 
> Subsequent LSMs have chosen to represent security information more
> directly. Smack and AppArmor use pointers to structures containing
> relevant information. Alas, these pointers do not fit in the u32 secmark
> on most modern architectures. These LSMs are required to provide a secid
> mapping to use secmarks.
> 
> Even with all LSMs that use secmarks having a secid to reference the
> security information the mechanism is imperfect. A system that wants
> to use multiple LSMs that use secmarks is constrained by the size
> of the secmark. There is no rational way to fit multiple secids in a
> secmark. While it would be possible to allow one LSM to use the secmark
> and any others to be told it is unavailable, this has been deemed an
> unacceptable limitation.
> 
> There is a lsm_prop structure available that contains security information
> for any LSM that maintains it. The secmark cannot, unfortunately,
> contain one. Instead, an x-array of lsm_prop structures is maintained,
> and the index (secxa) is used in the secmark instead of the single LSM
> restricted secid.
> 
> Uses of security_secctx_to_secid() have been changed to
> security_secctx_to_lsmprop() in the netfilter and iptables code.
> The security_secmark_relabel_packet() function has been updated to accept
> an lsm_prop pointer rather than a secid.
> To support multiple LSMs using a secmark it is necessary to re-evaluate
> which lsm_prop structure represents the current security information
> at each step where the secmark can be set. Smack sets the secmark for
> every packet.  Netfilter, used by SELinux, Smack and AppArmor, will set
> the secmark on selected packets at a later time. If Smack and AppArmor
> are active on a system Smack will set the secmark initially, and AppArmor
> may reset it by netfilter rule.
> 
> v2: Address issues raised by Sashiko
>  - Configuration option insufficiencies
>  - Locking issues
> 
> https://github.com/cschaufler/lsm-stacking#secmark-xa-7.2-rc7-v2
> 
> Casey Schaufler (7):
>   net, smack: Create a function to set secmarks
>   LSM: Implement x array functions for secmarks
>   LSM: Two hooks for manipulating struct lsm_prop
>   SELinux: hooks for secctx_to_lsmprop and update_lsmprop
>   Smack: hooks for secctx_to_lsmprop and update_lsmprop
>   Apparmor: hooks for secctx_to_lsmprop and update_lsmprop
>   net, lsm: Change skb secmarks to x-array indexes
> 
>  include/linux/lsm_hook_defs.h     |   6 +-
>  include/linux/lsm_secxa.h         |  33 ++++++++
>  include/linux/security.h          |  20 ++++-
>  net/netfilter/nfnetlink_queue.c   |  12 ++-
>  net/netfilter/nft_meta.c          |  20 +++--
>  net/netfilter/xt_CONNSECMARK.c    |   3 +-
>  net/netfilter/xt_SECMARK.c        |  19 +++--
>  security/Makefile                 |   1 +
>  security/apparmor/include/secid.h |   4 +
>  security/apparmor/lsm.c           |   2 +
>  security/apparmor/net.c           |   8 +-
>  security/apparmor/secid.c         |  21 +++++
>  security/lsm_secxa.c              | 127 ++++++++++++++++++++++++++++++
>  security/security.c               |  38 ++++++++-
>  security/selinux/hooks.c          |  87 +++++++++++++++++---
>  security/smack/smack_lsm.c        |  43 +++++++++-
>  security/smack/smack_netfilter.c  |  11 ++-
>  17 files changed, 417 insertions(+), 38 deletions(-)
>  create mode 100644 include/linux/lsm_secxa.h
>  create mode 100644 security/lsm_secxa.c
> 
> -- 
> 2.54.0

I probably did a poor job explaining myself when we've talked about this
in the past, but I've always envisioned this as a more generic mechanism
rather than something dedicated to just secmarks.  As we all know, the
netdev folks are very strongly against adding a security blob pointer to
the sk_buff struct, which bring a number of challenges not only for LSM
stacking, but even traditional single-LSM use cases that rely heavily on
explicit packet labeling.  My thinking was that we could allocate and
manage a security blob for packets, just as we do for other kernel
entities, but instead of linking it directly to the sk_buff via a void
pointer, we would like to the sk_buff via an xarray index that we would
store in the existing secmark field.  Those LSMs which support secmarks
today would simply place their secmarks in their new skb security blob
as opposed to directly in the sk_buff itself.

I'm sure there are a lot of tricky bits, mostly around properly matching
up with the sk_buff's lifecycle, but I'm somewhat hopeful we could follow
in the skb_ext footsteps as I believe both behave similarly.  In fact,
it may be worth checking to see if netdev is now open to the idea of
using a skb_ext entry as a security blob; they haven't been willing to
do that in the past, but it has been a few years, maybe things are
different now?  We may be able to sweeten the deal by offering to hand
the secmark's 32-bits back over to them in trade (assuming we are able
to make secmarks work inside the new skb_ext security blob idea).

I don't think the LSM framework code would be too awful.  I imagine one
would need a security/lsm_skb.c file implementing these four basic
functions (and probably some additional fluff):

/**
 * security_skb_alloc_blob - allocate a packet's security blob
 * @skb: the packet
 * @gfp: allocation flags
 *
 * Ensure that @skb has a security blob allocated and assigned to it,
 * if a blob has already been assigned to the packet it will remain
 * unchanged.
 *
 * Return: Returns 0 if successful or a blob was already assigned,
 *         otherwise a negative error code is returned.
 */
int security_skb_alloc_blob(struct sk_buff *skb, gfp_t gfp);

/**
 * security_skb_free_blob - free a packet's security blob
 * @skb: the packet
 *
 * Free a packet's security blob and release any associated LSM state.
 */
void security_skb_free_blob(struct sk_buff *skb)

/**
 * security_skb_clone_blob - clone a packet's security blob
 * @dst: destination packet
 * @src: source packet
 * @gfp: allocation flags
 *
 * Clone the security blob in @src to @dst.
 *
 * Return: Returns 0 if successful, otherwise a negative error code is
 *         returned.
 */
int security_skb_clone_blob(struct sk_buff *dst, struct sk_buff *src,
                            gfp_t gfp);

/**
 * security_skb_get_blob - get a LSM's share of a packet's security blob
 * @skb: the packet
 * @lsm_id: the LSM
 *
 * Looks up the security blob associated with @skb and return a pointer
 * to the start of the buffer assigned to the LSM specified by @lsm_id.
 *
 * Return: Pointer to the security blob buffer assigned to @lsm_id, NULL
 *         on error.
 */
void *security_skb_get_blob(struct sk_buff *skb, int lsm_id);

... beyond that, I would expect that individual LSMs would interoperate
with the new skb security blobs similar to how they interoperate with
other security blobs today.  The only significant difference is that
instead of fetching the blob via adding an offset to a void security
pointer, they would fetch the blob via a call to security_skb_get_blob().

--
paul-moore.com
