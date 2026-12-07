Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680646;
	b=5hED4jHCbdWHdOT2rBk7rNceo8HrcW7HtjN3cWPBZr9LXIHC75sjmH8bt+EACJJGcKuG
	 l9C1sb8iKXMU8bfP93m8mwvBWftBVc7e0g05HwYZXvoeSCj+md1HxB7LZF1KhT9Bjj7Ns
	 G3g9JrJeDwpyCquQdLn0K5jSqLoBA55K4UHP51gPbUrt4e7e2DaYayBxUGcaf8qBaqfse
	 DsDYDx66LecsFZAy6WNS41qOI4l6Dn6PEKyik3Ppa6CBMy03+0AeQgCNvgayvWfNmp1zT
	 UaZWQHvobzPkfRoxyA6VlAKzaPhut0P7q1OznGc3250PDggDxQFyg48fPPFhJI5uMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=46n55mzubNFyBF3RqxUPHnTlqMLIx1LFvX2H200u0KY=;
	b=COorEy5Q8qJKGDC9MvdWjfY29ZHtTIsjdYJjT5PATWQ5YoK5w1fvibf/rsTCk2l+dRjD
	 er1UYUzAhenXNUrc2H6jUdgTEpCNR+ItmROdN7EpumsMs16K+ICXzvGeFiFLcecmUy5X5
	 WPk7gOs2AcNuwfR3WupDZIHTXtUi0zNlwqVYpLIczvjmWtBGrkBs1Ddic5tI4faMexLaC
	 1fifHIgi7dES2D1qNMfD8XnRv8UCoBlmG95al/sQGKJq3+libTp5j4Sa0dDB93yFyOH8S
	 mBn8T6rwqZ3ImcccfpPVdsrmpjNqzvb2QZraFFYmr5TAvQSKR3kJ+hB16vsA73s3tvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+alafSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F601606A31C;
	Mon,  7 Dec 2026 21:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+alafSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB0F1F00A10;
	Mon,  7 Dec 2026 21:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680645;
	bh=46n55mzubNFyBF3RqxUPHnTlqMLIx1LFvX2H200u0KY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+alafShfzXAFpDdjnilDbiHUdSI+2+DtAutzMf6HezK47cDnYpGjioFwTKV4fCJo
	 cObgMpukUNjDW4WEFPRzzHW9lG5V8YFz7FekNsatLkC7XTC5+Rd7zKE+vagHZr9nzy
	 i65R/7QLoJkoCPZta+4i2ZLtvkK54WA6WYkwXwrfMPn7/hubzgHVoT2Bq3SlRXW7Gr
	 /smNjk3QqC5+tslP+hT7tr8LJUcqUm3faPfSBxIQgmWdaFPQYnyb9yymvH+PNiFS9H
	 6pM/MKsup3jkVTDa4sK5nXVP8IJCGIsYmymM3FF5ewJqeQKvCX6nn3YCtu2L5EoL/p
	 38TGFcFAInKjQ==
Message-ID: <sashiko-outbox-255222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 18/20] selftests/digest_cache: Add kernel module for
 selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-16-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-16-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:57:25 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] selftests/digest_cache: wrong Kconfig guard for
  regs_get_kernel_argument()
- [Medium] selftests/digest_cache: missing CONFIG_SECURITY=3Dy and fatal
  kprobe init fail
- [Medium] selftests/digest_cache: unconditional module build breaks
  kselftest workflows
- [Medium] selftests/digest_cache: wrong 32-bit arg slot in
  kernel_post_read_file_hook()
- [Medium] selftests/digest_cache: non-raw locks and SLUB in kprobe
  pre_handler
- [Low] selftests/digest_cache: kernel-doc mismatches in common.h and
  kern.c
- [Low] selftests/digest_cache: lookup globals mutated before validation
  errors
- [Low] selftests/digest_cache: verifier loop aborts early on update()
  error
- [Low] selftests/digest_cache: prefetch_buf cleared before disabling
  VERIF_PREFETCH
- [Low] selftests/digest_cache: testmod Kbuild object ../common.o
  escapes M=3D directory
--

commit 02e67298339a591e318ac3b419a73731fea0814d
Author: Roberto Sassu <roberto.sassu@huawei.com>

selftests/digest_cache: Add kernel module for selftests

This commit adds the digest_cache_kern.ko test module and its build
infrastructure, exposing a /sys/kernel/digest_cache_debug sysfs interface
and a kprobe on security_kernel_post_read_file() for Integrity Digest Cache
selftests.

> diff --git a/tools/testing/selftests/digest_cache/Makefile b/tools/testin=
g/selftests/digest_cache/Makefile
> new file mode 100644
> index 0000000000000..a2581a7409127
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/Makefile
> @@ -0,0 +1,18 @@
> +# SPDX-License-Identifier: GPL-2.0 OR MIT
> +TEST_GEN_PROGS_EXTENDED =3D digest_cache_kern.ko
> +
> +$(OUTPUT)/%.ko: $(wildcard common.[ch]) testmod/Makefile testmod/kern.c
> +	$(call msg,MOD,,$@)
> +	$(Q)$(MAKE) -C testmod
> +	$(Q)cp testmod/digest_cache_kern.ko $@

[Severity: Medium]
Does unconditionally building digest_cache_kern.ko in the default kselftest
TARGETS break standard kselftest build workflows?

tools/testing/selftests/Makefile adds digest_cache to TARGETS, and
testmod/Makefile invokes Kbuild against KDIR ?=3D ../../../../.. with M=3D$=
$PWD
without checking for a prepared kernel build directory.  Running make heade=
rs
&& make -C tools/testing/selftests on a clean tree, or passing O=3D pointin=
g to
a selftests-only output directory, fails because .config and Module.symvers
are missing.  Even with a prebuilt kernel, M=3D$$PWD writes build artifacts=
 into
the source tree and fails on read-only trees.

Gating the module build on $(wildcard $(KDIR)/Module.symvers) (as in
tools/testing/selftests/mm/Makefile) and checking O=3D/KBUILD_OUTPUT before
falling back would avoid breaking those builds.

[ ... ]

> diff --git a/tools/testing/selftests/digest_cache/common.h b/tools/testin=
g/selftests/digest_cache/common.h
> new file mode 100644
> index 0000000000000..ab2c5b15f77d8
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/common.h
> @@ -0,0 +1,72 @@

[ ... ]

> +enum commands {
> +	FOR_EACH_COMMAND(GENERATE_DIGEST_CACHE_ENUM)
> +	DIGEST_CACHE__LAST
> +};

[ ... ]

> +enum VERIFS {
> +	FOR_EACH_VERIF(GENERATE_DIGEST_CACHE_ENUM)
> +	VERIF__LAST
> +};

[Severity: Low]
The kernel-doc blocks for enum commands and enum VERIFS omit
@DIGEST_CACHE__LAST and @VERIF__LAST, which triggers kernel-doc warnings.

Similarly, the kernel-doc comment for digest_cache_debug_store() in
testmod/kern.c documents "Return: Zero on success", whereas it returns
(ssize_t)buf_len on success.

> diff --git a/tools/testing/selftests/digest_cache/config b/tools/testing/=
selftests/digest_cache/config
> new file mode 100644
> index 0000000000000..b65bc2fdfb5d7
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/config
> @@ -0,0 +1,5 @@
> +CONFIG_INTEGRITY_DIGEST_CACHE=3Dy
> +CONFIG_DIGEST_CACHE_TLV_PARSER=3Dy
> +CONFIG_KPROBES=3Dy
> +CONFIG_MODULES=3Dy
> +CONFIG_MODULE_UNLOAD=3Dy

[Severity: Medium]
Should CONFIG_SECURITY=3Dy be enabled here, and should digest_cache_debug_i=
nit()
fall back to kp_registered =3D false when register_kprobe() fails?

CONFIG_INTEGRITY_DIGEST_CACHE does not select CONFIG_SECURITY, and
CONFIG_SECURITY defaults to n.  When CONFIG_SECURITY=3Dn,
security_kernel_post_read_file() is a static inline stub in
include/linux/security.h with no kernel symbol, so register_kprobe() returns
-ENOENT (or -EOPNOTSUPP when CONFIG_KPROBES=3Dn).

Because digest_cache_debug_init() aborts module load on that error instead =
of
leaving kp_registered =3D false, the entire selftest suite fails to run eve=
n for
non-verifier tests.

> diff --git a/tools/testing/selftests/digest_cache/testmod/Makefile b/tool=
s/testing/selftests/digest_cache/testmod/Makefile
> new file mode 100644
> index 0000000000000..1ba1c7f08658f
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/testmod/Makefile
> @@ -0,0 +1,16 @@
> +KDIR ?=3D ../../../../..
> +
> +MODULES =3D digest_cache_kern.ko
> +
> +obj-m +=3D digest_cache_kern.o
> +
> +digest_cache_kern-y :=3D kern.o ../common.o
> +
> +all:
> +	+$(Q)$(MAKE) -C $(KDIR) M=3D$$PWD modules
> +
> +clean:
> +	+$(Q)$(MAKE) -C $(KDIR) M=3D$$PWD clean

[Severity: Low]
Does referencing ../common.o in digest_cache_kern-y escape the M=3D external
module directory?

Kbuild emits ../common.o and its metadata into the parent directory of M=3D=
 (or
MO=3D), which Kbuild's external-module clean target does not traverse.  Dir=
ect
make -C testmod clean leaves common.o and .common.o.cmd behind, the parent
Makefile's rm -Rf workaround misses optional Kbuild artifacts like *.dwo or
*.o.thinlto.bc, and building with MO=3D<dir> writes outside <dir> into <dir=
>/..

Keeping all module objects inside testmod/ avoids escaping M=3D and removes=
 the
need for the parent cleanup workaround.

> diff --git a/tools/testing/selftests/digest_cache/testmod/kern.c b/tools/=
testing/selftests/digest_cache/testmod/kern.c
> new file mode 100644
> index 0000000000000..7cd771f96dadd
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/testmod/kern.c
> @@ -0,0 +1,737 @@

[ ... ]

> +	ret =3D digest_cache_verif_set(file, verifs_str[VERIF_FILENAME],
> +				     filename.name.name, flen + 1, GFP_ATOMIC);

[ ... ]

> +	spin_lock(&prefetch_lock);
> +	prefetch_buf_off +=3D scnprintf(prefetch_buf + prefetch_buf_off,
> +				      sizeof(prefetch_buf) - prefetch_buf_off,
> +				      "%s%s", prefetch_buf_off ? "," : "",
> +				      filename.name.name);
> +	spin_unlock(&prefetch_lock);

[Severity: Medium]
Is it safe to take non-raw spinlocks and perform regular SLUB allocations
inside the kernel_post_read_file_hook() kprobe pre_handler?

Kprobe pre_handlers run with preemption disabled, and on x86 int3 breakpoint
kprobes (when CONFIG_KPROBES_ON_FTRACE is disabled or before optprobe
optimization) exc_int3() executes them in NMI/hardirq context via
irqentry_nmi_enter().

prefetch_lock is a regular spinlock_t acquired in prefetch_update() and with
IRQs enabled in prefetch_read() and digest_cache_debug_store().  On
CONFIG_PREEMPT_RT this sleeps in atomic context; with lockdep on int3 kprob=
es
it triggers invalid wait-context and HARDIRQ-ON-W vs IN-HARDIRQ-W violation=
s.

Similarly, filename_update() and number_update() call
digest_cache_verif_set(..., GFP_ATOMIC) -> digest_cache_verif_add(), which
performs regular SLUB allocations/frees (not NMI-safe and sleeping on
PREEMPT_RT) and acquires non-raw spin_lock(&digest_cache->lock), while
digest_cache_verif_read() acquires that lock with IRQs enabled.

These callbacks and digest_cache_verif_add() also call pr_debug() from insi=
de
the kprobe pre_handler.

[ ... ]

> +	lookup_algo =3D algo;
> +
> +	digest_type =3D match_string(digest_cache_types, DIGEST_CACHE_TYPE__LAS=
T,
> +				   digest_type_str);
> +	if (digest_type < 0) {
> +		pr_debug("Unknown digest type %s\n", digest_type_str);
> +		return digest_type;
> +	}
> +
> +	lookup_digest_type =3D digest_type;
> +
> +	ret =3D hex2bin(digest, digest_str, hash_digest_size[algo]);
> +	if (ret < 0) {
> +		pr_debug("Invalid digest %s:%s\n", algo_str, digest_str);
> +		return ret;
> +	}
> +
> +	filp =3D filp_open(path_str, O_RDONLY, 0);
> +	if (IS_ERR(filp)) {
> +		pr_debug("Cannot open file %s\n", path_str);
> +		return (int)PTR_ERR(filp);
> +	}

[ ... ]

> +	lookup_filp =3D filp;

[Severity: Low]
Can an error in handle_digest_cache_lookup_digest_cmd() leave lookup_algo a=
nd
lookup_digest_type out of sync with lookup_filp and found_serial?

lookup_algo and lookup_digest_type are updated before digest_type validatio=
n,
hex2bin(), and filp_open() succeed, while lookup_filp and found_serial still
refer to the previous lookup.  A subsequent DIGEST_CACHE_LOOKUP_REVALIDATE
would then revalidate the old file and serial with mismatched metadata.
Assigning both alongside lookup_filp avoids this.

[ ... ]

> +	case DIGEST_CACHE_ENABLE_VERIF:
> +	case DIGEST_CACHE_DISABLE_VERIF:
> +		if (!kp_registered) {
> +			ret =3D -EOPNOTSUPP;
> +			break;
> +		}
> +
> +		spin_lock(&prefetch_lock);
> +		memset(prefetch_buf, 0, sizeof(prefetch_buf));
> +		prefetch_buf_off =3D 0;
> +		spin_unlock(&prefetch_lock);
> +		fallthrough;
> +	case DIGEST_CACHE_SET_VERIF:
> +		ret =3D handle_digest_cache_verif_cmd(data_ptr, cmd, cmd_str);
> +		break;

[Severity: Low]
Can clearing prefetch_buf before disabling VERIF_PREFETCH race with a
concurrent prefetch_update() and leave stale data in prefetch_buf?

CPU0                                  CPU1
digest_cache_debug_store()            kernel_post_read_file_hook()
  spin_lock(&prefetch_lock)             READ_ONCE(verifs_methods[i].enabled)
  memset(prefetch_buf, 0, ...)          prefetch_update()
  prefetch_buf_off =3D 0
  spin_unlock(&prefetch_lock)
                                          spin_lock(&prefetch_lock)
                                          scnprintf(prefetch_buf, ...)
                                          spin_unlock(&prefetch_lock)
  handle_digest_cache_verif_cmd()
    WRITE_ONCE(..., false)            <-- stale entry left in prefetch_buf

Because DIGEST_CACHE_GET_PUT runs without request_mutex (and other kernel
paths can read digest lists concurrently), CPU1 can pass the lockless enabl=
ed
check and append to prefetch_buf after CPU0 clears it and before
VERIF_PREFETCH is disabled.

Clearing prefetch_buf before validating verif_index also wipes prefetch_buf
when toggling VERIF_FILENAME or VERIF_NUMBER, or when an unknown verifier
name is passed.  Updating VERIF_PREFETCH and clearing prefetch_buf under
prefetch_lock inside handle_digest_cache_verif_cmd() (and re-checking enabl=
ed
under prefetch_lock in prefetch_update()) prevents both issues.

[ ... ]

> +static int __kprobes
> +kernel_post_read_file_hook(struct kprobe *p __always_unused,
> +			   struct pt_regs *regs)
> +{
> +	struct file *file =3D (struct file *)regs_get_kernel_argument(regs, 0);
> +	enum kernel_read_file_id id =3D regs_get_kernel_argument(regs, 3);

[Severity: Medium]
Does regs_get_kernel_argument(regs, 3) read the wrong slot on 32-bit
architectures?

security_kernel_post_read_file(struct file *file, char *buf, loff_t size,
enum kernel_read_file_id id) takes a 64-bit loff_t as parameter 2.  On 32-b=
it
architectures selecting HAVE_FUNCTION_ARG_ACCESS_API (i386, powerpc32,
riscv32, loongarch32), regs_get_kernel_argument() indexes 32-bit unsigned l=
ong
slots, so size occupies two slots and slot 3 reads half of size instead of =
id.

This silently breaks verifier selftests on those 32-bit targets and can cau=
se
unrelated 8-byte kernel_read_file() calls to match READING_DIGEST_LIST.

> +
> +	if (id !=3D READING_DIGEST_LIST)
> +		return 0;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(verifs_methods); i++) {
> +		if (!READ_ONCE(verifs_methods[i].enabled))
> +			continue;
> +
> +		ret =3D verifs_methods[i].update(file);
> +		if (ret < 0)
> +			return 0;
> +	}

[Severity: Low]
Should this loop continue instead of returning early when one verifier's
update() callback fails?

Returning 0 propagates no error to the kprobe and skips all subsequent enab=
led
verifiers.  For example, when VERIF_NUMBER returns -EINVAL on a valid digest
list filename lacking a numeric suffix, VERIF_PREFETCH is silently skipped.

[ ... ]

> +#ifdef CONFIG_HAVE_REGS_AND_STACK_ACCESS_API
> +	kp.pre_handler =3D kernel_post_read_file_hook;
> +
> +	ret =3D register_kprobe(&kp);
> +	if (ret < 0) {
> +		pr_err("register_kprobe failed, returned %d\n", ret);
> +		return ret;
> +	}
> +
> +	kp_registered =3D true;
> +#else
> +	pr_warn("No CONFIG_HAVE_REGS_AND_STACK_ACCESS_API, verifiers unavailabl=
e\n");
> +#endif

[Severity: Medium]
Should this guard (and the one around kernel_post_read_file_hook()) check
CONFIG_HAVE_FUNCTION_ARG_ACCESS_API instead of
CONFIG_HAVE_REGS_AND_STACK_ACCESS_API?

regs_get_kernel_argument() is provided only when
CONFIG_HAVE_FUNCTION_ARG_ACCESS_API is selected (as guarded in
kernel/trace/trace_kprobe.c).  Eight architectures (including arm, mips, and
sparc) select HAVE_REGS_AND_STACK_ACCESS_API without
HAVE_FUNCTION_ARG_ACCESS_API, so building digest_cache_kern.ko fails on tho=
se
targets with an undeclared function error.

The warning message here and the commit message should be updated to match =
as
well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D18
