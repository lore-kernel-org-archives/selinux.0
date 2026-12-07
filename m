Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672444;
	b=ka9b5iNTeVGGMKzKh/g/2eL0wSE6TMbl/sQzrcwbRS3q/4ELyUp4MxyGWU8ICnQet0ak
	 7P7Z0jBPlAeejCTWcHNZg4OzD9uSl4Om7td/R9s6SBFXtEHR7k8SzA9zxCthHIjf3l0x1
	 TI4ffaEB79TzaJRbXAOdLnwv3HCVdU1HeJa3A2xn8Rgd7rtKGfBzGUDh3QE2fsFDERbzu
	 hnrjG/k43p+7kBEujOYUcYDXaolwEaym0QlBWMDrEqsBntrzk8HvTYfEIsW/LnjKVyTNq
	 2svCQs9H3z9/RDTzS82U6syJ6ITD85ZxUi8lf6CqkqK33Jr7NqLrNZjuP2Wzo5JrEzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/SLAD/PrTQSc1U+D3d3t6GaGrPu17ZbvZdvBIHs+gmA=;
	b=wuRob9pLG0qoRoew67TlE5WWWTVU55W1xKEZPYwvqrJKHNLHM88cdqafpscKz9GjkUtg
	 ys7IoTNPScr2NJIsv87ULB1d0eMtVccWTDrddekf7rIX+rwVjoFZoH83ZRslaC5owbl6Z
	 m8nyLWvB5HT0f4xaG4EdXq0PR6JmjJ+EBGfmtN3kcK6eFt0DhcjpgwO89qxBQrrw5YlhZ
	 YTxyLMT5fT7CQ5X/D/S26Ef4rNaG1pN5qlhOim2L4N2d+EHoS6xzYQTbZ8NmJG/RLUV4a
	 5mMRtsKbqTpuD1Nig3U6NFZZYLEuj5TR6pTdORIMXeG3UYUwB4u5zW9eF4fU+Sv88ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwl69LTW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFA9606A31C;
	Mon,  7 Dec 2026 19:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwl69LTW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CD91F0093B;
	Mon,  7 Dec 2026 19:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672444;
	bh=/SLAD/PrTQSc1U+D3d3t6GaGrPu17ZbvZdvBIHs+gmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jwl69LTWY6sd923mRHAhWU/CwGFCP4TS2BqJJlUSrswhZBI6rH6d+jiSW7H6BjZLi
	 zxT+Xi/68KhHDWEF7eZvL/UP8FUa+iBznPfhJa5573+IL6CEYf0qZOEpRkt0ClkaVR
	 7MdkIWbYJrxo3CWvzKnlBJsK0hGiCs0xKUdcTjHuklpGMe4Si+9iaj5xfd2XI0DAHs
	 XmbNsiX3+PZZ2FuSY7A6s52DPh9+HvZC6YnSpVcuGJfj9eCOC4J8KD7to7xZ/xD5we
	 opn05hc9oXsexayjIn8I0y6QObRfi6AdNqNJAN8+1msOHcB2K5M/3/yC4CY+4qjByM
	 HfZ1MgqHrt3uQ==
Message-ID: <sashiko-outbox-254916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/20] digest_cache: Add management of verification
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-10-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-10-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:40:43 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] digest_cache: spin_lock() and slab allocs unsafe in kprobe
  verif context
- [Medium] digest_cache: kprobe-unsafe slab alloc and free in
  digest_cache_verif_add()
- [Low] digest_cache: commit message says verif set on open instead of
  read
- [Low] digest_cache: 32-bit offset truncation in
  digest_cache_verif_read()
--

commit 7f41bbbe374bd3461b84f2b00b90fbfd67bcc555
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Add management of verification data

This patch adds APIs to attach, read, and free opaque verification data on
a digest cache, protected by a new spinlock on struct digest_cache.

> Introduce digest_cache_verif_set() to the Client API, to let the chosen
> Integrity Providers evaluate the digest list being used to create a digest
> cache at the time the Integrity Digest Cache opens it. The Integrity
> Providers can find that a digest list is being opened from the file type
> (READING_DIGEST_LIST) passed to the security hooks.

[Severity: Low]
Should this say "reads" and "being read" instead of "opens" and "being
opened"?

In digest_cache_populate(), kernel_file_open() runs before the file is
stored in digest_cache_files via xa_store(), so calling
digest_cache_verif_set() during file open fails with -ENOENT.
READING_DIGEST_LIST is passed during kernel_read_file(), which matches the
kernel-doc of digest_cache_verif_set().

> diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
> index d72d47bb88a7a..e44eff99fcd45 100644
> --- a/fs/digest_cache/internal.h
> +++ b/fs/digest_cache/internal.h

[ ... ]

> @@ -89,6 +108,8 @@ struct digest_cache {
>  	u64 serial;
>  	u64 seq_num;
>  	unsigned long flags;
> +	struct list_head verif_data;
> +	spinlock_t lock;
>  };

[Severity: High]
Can digest_cache->lock be a plain spinlock_t acquired with spin_lock() if
digest_cache_verif_set() is called from a kprobe handler?

Kprobe handlers execute with preemption disabled (for example in
kprobe_ftrace_handler()), and x86 int3 kprobes run in NMI context with
local IRQs disabled via exc_int3() -> irqentry_nmi_enter().  On
CONFIG_PREEMPT_RT, spinlock_t maps spin_lock() to sleeping rt_spin_lock(),
triggering sleeping-in-atomic-context bugs from any kprobe handler; on
non-RT kernels, acquiring spinlock_t inside an NMI kprobe violates
CONFIG_PROVE_RAW_LOCK_NESTING.

Because digest_cache_alloc_init() publishes digest_cache in
digest_cache_serials before digest_cache_populate() runs,
digest_cache_verif_read() can hold digest_cache->lock with IRQs enabled on
the same CPU where an IRQ-disabled kprobe calls digest_cache_verif_set():

digest_cache_verif_read()
  spin_lock(&digest_cache->lock)
  <int3 kprobe>
    digest_cache_verif_set()
      digest_cache_verif_add()
        spin_lock(&digest_cache->lock)  <-- spins forever

This risks a same-CPU deadlock and triggers lockdep IRQ-state inversion
warnings.  Additionally, neither digest_cache_verif_set() nor
digest_cache_verif_read() (which reaches might_sleep() via
digest_cache_put()) documents its calling-context constraints.  Supporting
kprobe callers safely requires raw_spinlock_t with
raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore() (along with
atomic/NMI-safe allocation), or dropping kprobe support and documenting the
sleepable contract.

> diff --git a/fs/digest_cache/verif.c b/fs/digest_cache/verif.c
> new file mode 100644
> index 0000000000000..1ce57620ab356
> --- /dev/null
> +++ b/fs/digest_cache/verif.c

[ ... ]

> +static int digest_cache_verif_add(struct digest_cache *digest_cache,
> +				  const char *verif_id, const void *data,
> +				  size_t data_len, gfp_t flags)
> +{
> +	struct digest_cache_verif *new_verif, *verif;
> +	int ret =3D -ENOMEM;
> +
> +	new_verif =3D kzalloc_obj(*new_verif, flags);
> +	if (!new_verif)
> +		goto out;
> +
> +	new_verif->verif_id =3D kstrdup(verif_id, flags);
> +	if (!new_verif->verif_id) {
> +		free_verif(new_verif);
> +		goto out;
> +	}
> +
> +	new_verif->data =3D kmemdup(data, data_len, flags);
> +	if (!new_verif->data) {
> +		free_verif(new_verif);
> +		goto out;
> +	}

[Severity: Medium]
Are kzalloc_obj(), kstrdup(), kmemdup(), and kfree() in free_verif() safe
to call from a kprobe handler even when flags is GFP_ATOMIC?

Standard SLUB allocations and kfree() do not support preempt-disabled
contexts on CONFIG_PREEMPT_RT (where SLUB acquires sleeping locks) or NMI
context such as x86 exc_int3() kprobes (which require kmalloc_nolock() and
kfree_nolock()).  Calling digest_cache_verif_set() from a kprobe handler
can therefore trigger sleeping-in-atomic bugs on PREEMPT_RT or SLUB lock
deadlocks in NMI context.

[ ... ]

> +	spin_lock(&digest_cache->lock);
> +	list_for_each_entry(verif, &digest_cache->verif_data, list) {
> +		if (!strcmp(verif->verif_id, verif_id)) {
> +			verif_data_len =3D verif->data_len;
> +			if (offset < 0 || (size_t)offset > verif_data_len) {
> +				ret =3D -EINVAL;
> +				break;
> +			}
> +
> +			to_read =3D (ssize_t)min_t(size_t, buf_len,
> +						 verif_data_len - offset);
> +			memcpy(buf, verif->data + offset, to_read);
> +			ret =3D 0;
> +			break;
> +		}
> +	}

[Severity: Low]
Can casting offset to size_t here bypass the bounds check on 32-bit
architectures?

loff_t is 64-bit signed on all architectures while size_t is 32-bit
unsigned on 32-bit systems, so (size_t)offset drops the upper 32 bits.  A
positive offset >=3D 4 GiB whose low 32 bits are <=3D verif_data_len passes=
 the
check, wraps verif_data_len - offset and verif->data + offset, and silently
reads from the wrapped offset instead of returning -EINVAL.

Comparing (u64)offset > verif_data_len and casting offset to size_t
afterward avoids the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D12
