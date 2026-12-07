Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660168;
	b=WMAcp8bUYsEVD0Jmm5Dw9x156ccrqE0M0jOxk67uRrn4o6dZIdodvrWvF+Lhi8kJIewU
	 r2br5BZYWNZzAKC5gx2OJjmdutmvMZ4BBUnk7r7pC4LqhOul9cYAGv/V1gIToysUU/e+T
	 DDYHYwC7tepphFrHyYfGxjzqEeVMV6f+GgShqWCn6TqooUfDVAMHf8I1S7HzrZPskL14m
	 QPEMlIz8NnBuaTOta/nLb67HNVJ+SGG7mwOzkcrA0PLhXemTDO/hVWUskJosaAx86FccS
	 LX3xZJHv11DE5W+ZtnUDPZKT20ERNr1nRBOXQZ7Uc1Djs/pR+yhwQ+ixgPQ0Q5rwmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sq6uLmKHrG+GSNqTsqKBnJA7d4LcSHTzh6bnT8cJhbM=;
	b=IW9QthisAOtSQVNpaqpWGK2CjqCax/NFYl1p+aEgEYVjXpDn1cLnatK4VabSKFEk1EuA
	 SS9g62YIVg8vQ2UHhz25NDbscnpp3zSvZRCzFfvI0o9YgzaJ7//oN1qzRDcoZ5HS2Yxh+
	 MEXlkPDO6HWe5jncsWcc2748mbeXNrqDA/xj3XMYo6lVp1XEewGaLZrNscdLz+843DNyS
	 KDEwnwR33812RC0lP64Lbu8HWfADhwUrCFSRHvz2rxn74KEgq8vIE062v2175T+0QGLeO
	 giCrsuXTl7FWJGZJWQsdKGgeJSpzavKycdXzdASIM3yD0EUqhjLgm8ITYtt/HI8QrNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOkb+0cv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C6A606A32F;
	Mon,  7 Dec 2026 16:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOkb+0cv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9BE1F00936;
	Mon,  7 Dec 2026 16:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660168;
	bh=sq6uLmKHrG+GSNqTsqKBnJA7d4LcSHTzh6bnT8cJhbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VOkb+0cvggEecJ2yck4GPRABWV+mvEua4SpSclTLNiBz94AlNWRa4TovTFDizDDnH
	 I+azZ+6/9QlhrrpyWLYwYjCTzC8tmyPc8djwC15hpO+Zg0dqUhKsrmTJjzvZDovxMw
	 MT65fa8XaIXizwwsdaaf5w1c4kXmyVXF+8rg/wbduCLzMRqkNapAVnfyr/u9HpC7nx
	 p0T8PWWAyXFF+lYDKBO4TeiambM/sW/m2MqzwWBUFjI6hNbEkbFWXTSFXX6Vvy/CER
	 +QJOqX/V9RxbqqqCOC9IHh0zIBpZauSmWJ5IESt7z8y8yeLzmXDvvEeHbmsboFLhF8
	 q2jdRz/EL6hgg==
Message-ID: <sashiko-outbox-254442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/20] module: Introduce ksys_finit_module()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207144609.401439-3-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207144609.401439-3-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:16:07 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] module: ksys_finit_module() clobbers audit_context union and
  leaks module name
- [Medium] module: idempotent() lacks recursion check for re-entrant
  ksys_finit_module()
- [Low] module: ksys_finit_module() breaks ksys_* API conventions and
  lacks docs
--

commit ad0000a497fb5e44a4dc5979a88ca4387cd21dca
Author: Roberto Sassu <roberto.sassu@huawei.com>

module: Introduce ksys_finit_module()

This commit adds ksys_finit_module() so in-kernel callers can load a
module from an open struct file with kernel-space parameters.

> diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
> index 552d9710a0d57..c78eb2dcb6b7c 100644
> --- a/include/linux/syscalls.h
> +++ b/include/linux/syscalls.h
> @@ -1270,6 +1270,16 @@ int ksys_ipc(unsigned int call, int first, unsigne=
d long second,
>  int compat_ksys_ipc(u32 call, int first, int second,
>  	u32 third, u32 ptr, u32 fifth);
> =20
> +#ifdef CONFIG_MODULES
> +int ksys_finit_module(struct file *f, const char *kargs, int flags);
> +#else
> +static inline int ksys_finit_module(struct file *f, const char *kargs,
> +				    int flags)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif
> +

[Severity: Low]
Should this helper use the ksys_* prefix and live in
include/linux/syscalls.h?  Existing ksys_*() helpers keep the syscall's
user-facing signature (int fd, __user pointers) and are shared with
SYSCALL_DEFINE*(), whereas this takes a struct file * and kernel kargs.

Declaring it in include/linux/syscalls.h rather than a module header also
leaves callers without the MODULE_INIT_* flags and relies on an indirect
forward declaration of struct file.

When CONFIG_MODULES is disabled, the stub returns -EOPNOTSUPP instead of
-ENOSYS like COND_SYSCALL(finit_module) and request_module(), diverging
from the commit message claim that it behaves like finit_module().

The new public API also lacks kernel-doc describing its context
requirements (sleepable non-async process context), struct file
expectations, NULL kargs handling, accepted flags, capability checks, and
return values.

> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 34e0204ea37c1..9024d8e728ff8 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c

[ ... ]

> @@ -3810,10 +3817,11 @@ static int init_module_from_file(struct file *f, =
const char __user * uargs, int
>  		info.len =3D len;
>  	}
> =20
> -	return load_module(&info, uargs, flags);
> +	return load_module(&info, uargs, kargs, flags);
>  }
> =20
> -static int idempotent_init_module(struct file *f, const char __user * ua=
rgs, int flags)
> +static int idempotent_init_module(struct file *f, const char __user *uar=
gs,
> +				  const char *kargs, int flags)
>  {
>  	struct idempotent idem;
> =20
> @@ -3822,7 +3830,7 @@ static int idempotent_init_module(struct file *f, c=
onst char __user * uargs, int
> =20
>  	/* Are we the winners of the race and get to do this? */
>  	if (!idempotent(&idem, file_inode(f))) {
> -		int ret =3D init_module_from_file(f, uargs, flags);
> +		int ret =3D init_module_from_file(f, uargs, kargs, flags);
>  		return idempotent_complete(&idem, ret);
>  	}
> =20
> @@ -3832,23 +3840,46 @@ static int idempotent_init_module(struct file *f,=
 const char __user * uargs, int
>  	return idempotent_wait_for_completion(&idem);
>  }

[Severity: Medium]
Can re-entering idempotent_init_module() via ksys_finit_module() on the
same file inode self-deadlock the calling task?

idempotent() hashes &idem solely by file_inode(f) without recording the
owning task.  When userspace loads a parser module via finit_module() and
an LSM hook inside kernel_read_file() triggers ksys_finit_module() on the
same module file, the inner call matches the outer entry on its own stack:

finit_module()
  idempotent_init_module()
    idempotent(&idem_outer, inode)     /* inserted into idem_hash */
    init_module_from_file()
      kernel_read_file()
        security_kernel_read_file()
          ...
            ksys_finit_module()
              idempotent_init_module()
                idempotent(&idem_inner, inode)  /* matches idem_outer */
                idempotent_wait_for_completion(&idem_inner)
                  <-- waits forever for current to unwind
    idempotent_complete(&idem_outer, ret)

Because idempotent_complete() on the outer entry only runs after
init_module_from_file() returns, the task blocks indefinitely in
wait_for_completion_interruptible().  Tracking the owning task in
struct idempotent would let idempotent() detect same-task recursion.

[ ... ]

> +int ksys_finit_module(struct file *f, const char *kargs, int flags)
> +{
> +	int err =3D finit_module_check(-1, NULL, kargs, flags);
> +
> +	if (err)
> +		return err;
> +
> +	return idempotent_init_module(f, NULL, kargs ?: "", flags);
> +}

[Severity: Medium]
Can calling ksys_finit_module() inside another audited syscall clobber
current->audit_context and leak context->module.name?

load_module() unconditionally calls audit_log_kern_module(), which sets
context->module.name =3D kstrdup(...) and context->type =3D AUDIT_KERN_MODU=
LE.
In struct audit_context, module shares an anonymous union with execve,
openat2, and mmap, discriminated only by context->type.

When ksys_finit_module() runs during an audited execve() (for example from
security_bprm_check()), exec_binprm() later calls audit_bprm() and
overwrites context->type =3D AUDIT_EXECVE and context->execve.argc without
freeing context->module.name.

At syscall exit, audit_free_module() only frees context->module.name when
context->type =3D=3D AUDIT_KERN_MODULE, permanently leaking the module name
string and losing the AUDIT_KERN_MODULE record.  Calling it during
openat2() or mmap() similarly clobbers the parent syscall's audit data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D2
