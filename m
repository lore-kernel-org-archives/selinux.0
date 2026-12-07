Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681471;
	b=f7NIufGnESrcWJpytjYiF9fpL6/DUgvCStJF9NKFCDrizWvq9zi9eCgIHXF7CJwi+swW
	 UXzxlJjxu4jX6qEhNvhHgoRqws31z6Fr4sVFskbT7FbtbRN7hEglnrJJ8yvMK0EfMpq/N
	 xX+BXYxhOPUlDOntJGiFLokk6uy4eJjc3d4iPnGJbP7b0OAlGvst2QWDNYLJaPaItFIvm
	 TGqdoeogq7QrKyymD2CDLkJlbzxe1qhLNMvmaNCBL2lGPFAU6/hPFQyoFuOg4cuHTeIja
	 OY04sQdMERfqWyTIyybYoN9ZCcHqkqzIunmQTRcLXpKiiLqZ1eQvgM50N9xIM1nNcgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vpZn5KRbz1hmXUqydB8YeV24d6x4F1GqDj0GKPrCMts=;
	b=48Y1Fdb0UtX5Q7eZb19nbJW/aQe/WnAecVquZq9894qzGCqlkkdePRHuzq2lJGJwT903
	 67Li/MO8qz1HbJgRlp5wDXEV8q9aIM+tome8nTsRKPGgnWZjaUrkJDsZl2dCKfu6k+fRl
	 VeDk/ZagjenDdylH3L2Q1fG6T3sza8tKxha7LAX0nfO9c7MfHXrVpv1dJi7pIM+eq/aTY
	 iqnEScv80h3liaJ4r9D/pp9ognJUlcbiRdCG0mylQeSI/vH+zg7ybnDkY1whv3mNI88+Z
	 hvxv+uUxcJYKEBYSuFodWtKMaC977i1tnp1rcj9Kz0teGXa7O2vX+2tMYorXevUtEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+qWbeCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20803606A681;
	Mon,  7 Dec 2026 22:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+qWbeCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69AE41F00936;
	Mon,  7 Dec 2026 22:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681470;
	bh=vpZn5KRbz1hmXUqydB8YeV24d6x4F1GqDj0GKPrCMts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+qWbeCd1OibPtc9znaBJyyqABcdPD4NCOkkYHHeS6rvDOSydvXXFcwNo7wCViwW2
	 IlbxrScJJmeTCL3wBISWMk04eSdusbJgpqqyQUlzm4I9a8onFZbtG3cofZtk7vreeJ
	 nkxZx/GgfHEN9NJ5Da9G4UMYAAOnDI7OSWoe9wZOuYn6KA7gUhfkkkH+bZ+SvTANTt
	 q1Md+8XUAwiIu3cIbgitmF4F1c6xAO4+Qlin8NNpZGTtxDmoJ7oPXNX31isAwj92C+
	 +YNOVZAowLCkXbytZ/1C3NPoR6zI5Z1i2fkrW4C7omrh4JmajcC8od9IfpAH7P5PAl
	 /fOKpqk3xEkcA==
Message-ID: <sashiko-outbox-255250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/20] selftests/digest_cache: Add selftests for the
 Integrity Digest Cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-17-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-17-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:11:10 +0000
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
- [Medium] selftests/digest_cache: fail instead of skip on missing
  prerequisites
- [Medium] selftests/digest_cache: test_init() leaks resources and sysfs
  state on error
- [Medium] selftests/digest_cache: non-POSIX fts.h dependency breaks
  musl libc builds
- [Medium] selftests/digest_cache: check_verif_data() disables prefetch
  after first file
- [Medium] selftests/digest_cache: sleeping ops in kprobe
  kernel_post_read_file_hook()
- [Medium] selftests/digest_cache: wrong Kconfig guard for
  regs_get_kernel_argument()
- [Medium] selftests/digest_cache: bad 32-bit arg index in
  kernel_post_read_file_hook()
- [Low] selftests/digest_cache: fd leaks and stale file in
  test_file_changes()
- [Low] selftests/digest_cache: errno clobbered before logging and
  return
- [Low] selftests/digest_cache: custom test wrapper and missing header
  guards
--

commit 1fc5daffdfa4a6f066c6e7c1603b1033db3bdbe9
Author: Roberto Sassu <roberto.sassu@huawei.com>

selftests/digest_cache: Add selftests for the Integrity Digest Cache

This commit adds userspace selftests, digest helpers, and a TLV digest list
generator for the Integrity Digest Cache under
tools/testing/selftests/digest_cache/.

> The tests which require verification data are skipped if the kernel does
> not have CONFIG_HAVE_REGS_AND_STACK_ACCESS_API enabled.

[Severity: Medium]
Should this check CONFIG_HAVE_FUNCTION_ARG_ACCESS_API instead of
CONFIG_HAVE_REGS_AND_STACK_ACCESS_API?

In tools/testing/selftests/digest_cache/testmod/kern.c (added in commit
"selftests/digest_cache: Add kernel module for selftests"),
kernel_post_read_file_hook() calls regs_get_kernel_argument(), which is
guarded by CONFIG_HAVE_FUNCTION_ARG_ACCESS_API in arch/Kconfig.
Architectures such as arm and mips select HAVE_REGS_AND_STACK_ACCESS_API
without defining regs_get_kernel_argument(), so building
digest_cache_kern.ko fails with an undeclared function error there.

> diff --git a/tools/testing/selftests/digest_cache/all_test.c b/tools/test=
ing/selftests/digest_cache/all_test.c
> new file mode 100644
> index 0000000000000..5188d4fd5bd20
> --- /dev/null
> +++ b/tools/testing/selftests/digest_cache/all_test.c
> @@ -0,0 +1,2327 @@

[ ... ]

> +#include <fts.h>

[Severity: Medium]
Will including <fts.h> break builds against musl libc?

fts_open(), fts_read(), and fts_close() in test_cleanup() are non-POSIX
and unavailable on musl.  Using POSIX nftw() from <ftw.h> or a small
opendir/unlinkat/rmdir helper would keep the test portable.

[ ... ]

> +#define TEST_F_CUSTOM(fixture, func) \
> +	TEST_F(fixture, func) { \
> +		ASSERT_EQ(0, func(self, _metadata)); \
> +	}

[Severity: Low]
Wrapping every test in TEST_F_CUSTOM() and returning -EINVAL after manual
if-and-log checks causes kselftest_harness to report only ASSERT_EQ(0,
func(self, _metadata)) instead of the failing assertion and values, and
leads to duplicate wrappers like default_path_file() / default_path_dir()
where FIXTURE_VARIANT would fit better.

Also, common_user.h and generators.h are missing include guards even
though generators.h defines struct digest and enum digest_cache_types.

[ ... ]

> +	base_dir =3D mkdtemp(self->base_dir);
> +	if (!base_dir) {
> +		write_log("Failed to create %s temp directory (%s)\n",
> +			  self->base_dir, strerror(errno));
> +		return -errno;
> +	}

[ ... ]

> +	self->module_loaded =3D true;
> +
> +	/* Open Integrity Digest Cache debug interface. */
> +	self->debugfd =3D open(DIGEST_CACHE_DEBUG_INTERFACE, O_RDWR, 0);
> +	if (self->debugfd =3D=3D -1) {
> +		write_log("Failed to open %s (%s)\n",
> +			  DIGEST_CACHE_DEBUG_INTERFACE, strerror(errno));
> +		return -errno;
> +	}

[ ... ]

> +	/* Write the path of the digest lists directory. */
> +	ret =3D set_default_path(self, _metadata, self->digest_lists_dir,
> +			       strlen(self->digest_lists_dir));
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Ensure that no verifier is enabled at the beginning of a test. */
> +	for (i =3D 0; i < VERIF__LAST; i++) {
> +		ret =3D send_cmd(self, _metadata, "%s|%s",
> +			       commands_str[DIGEST_CACHE_DISABLE_VERIF],
> +			       verifs_str[i]);
> +		if (ret =3D=3D -EOPNOTSUPP)
> +			self->no_kprobe =3D 1;
> +		else if (ret < 0)
> +			return ret;
> +	}

[Severity: Medium]
Does test_init() leak temporary directories, the loaded kernel module, and
modified sysfs state when an intermediate step fails?

kselftest_harness skips FIXTURE_TEARDOWN when FIXTURE_SETUP fails, so
test_cleanup() never runs.  If opening DIGEST_CACHE_PATH_INTERFACE fails
(for example with CONFIG_INTEGRITY_DIGEST_CACHE=3Dn) or the
DIGEST_CACHE_DISABLE_VERIF loop fails, /tmp/digest_cache_test_dirXXXXXX
and digest_cache_kern.ko are left behind, and
/sys/kernel/digest_cache/default_path remains overwritten with the
temporary directory path.  Unwinding acquired resources on error (with
guards in test_cleanup() for partially initialized state) would avoid
this.

[ ... ]

> +FIXTURE_SETUP(shared_data)
> +{
> +	ASSERT_EQ(0, test_init(self, _metadata));
> +}

[Severity: Medium]
Should missing kernel or environment prerequisites skip the tests instead
of failing them?

Because digest_cache is in tools/testing/selftests/Makefile TARGETS,
running make run_tests on a kernel without CONFIG_INTEGRITY_DIGEST_CACHE,
CONFIG_MODULES, or CAP_SYS_MODULE turns every negative return from
test_init() into a hard assertion failure across all 14 test cases instead
of calling SKIP() with a reason string.

[ ... ]

> +	ret =3D renameat(self->digest_lists_dirfd, digest_list_filename, fd,
> +		       digest_list_filename);
> +
> +	close(fd);
> +
> +	if (ret < 0) {
> +		write_log("Failed to rename %s (%s)\n", digest_list_filename,
> +			  strerror(errno));
> +		return -errno;
> +	}

[Severity: Low]
Can close(fd) and write_log() clobber errno from renameat() before it is
logged and returned?

The same pattern of calling write_log() before returning -errno appears in
set_default_path() and several other helpers, and set_default_path() also
logs strerror(errno) on a short positive write.  Saving errno immediately
after the failing syscall avoids misleading error reports.

[ ... ]

> +		ret =3D write(fd, test_str, strlen(test_str));
> +		if (ret !=3D (int)strlen(test_str)) {
> +			write_log("Failed to write to %s/%s (%s)\n",
> +				  self->digest_lists_dir, digest_list_filename,
> +				  strerror(errno));
> +			return (ret >=3D 0) ? -EIO : -errno;
> +		}
> +
> +		close(fd);

[ ... ]

> +	case FILE_RENAME:
> +		ret =3D renameat(self->digest_lists_dirfd, digest_list_filename,
> +			       self->digest_lists_dirfd,
> +			       digest_list_filename_new);

[Severity: Low]
Do the error-return paths in FILE_WRITE, FILE_FTRUNCATE, FILE_SETXATTR,
and FILE_REMOVEXATTR leak fd?

In addition, FILE_WRITE logs a stale strerror(errno) on a short positive
write, and FILE_RENAME leaves tlv-digest_list6 (containing digest 0) in
self->digest_lists_dir across later iterations of file_reset(), including
FILE_REMOVEXATTR.

[ ... ]

> +	for (i =3D NUM_DIGEST_LISTS_PREFETCH; i >=3D 0; i--) {
> +		ret =3D snprintf(digest_list_filename,
> +			       sizeof(digest_list_filename),
> +			       "%d-tlv-digest_list%d", i, i);

[ ... ]

> +		ret =3D gen_tlv_list_seq(self->digest_lists_dirfd,
> +				       digest_list_filename,
> +				       HASH_ALGO_SHA256,
> +				       DIGEST_CACHE_TYPE_CONTENT, i, 1,
> +				       TLV_NO_FAILURE);

[ ... ]

> +		/* Perform the test with the digest list set in the xattr. */
> +		ret =3D _check_verif_data(self, _metadata, digest_list_filename,
> +					i, HASH_ALGO_SHA256);

[Severity: Medium]
Does generating and immediately querying each digest list in the same loop
defeat prefetching in verif_data_prefetch()?

On the first iteration (i =3D 102), self->digest_lists_dir has only one
file, so digest_cache_dir_lookup_filename() sees dir_entries_added =3D=3D
dir_num_entries (1 =3D=3D 1) and calls digest_cache_prefetch_disable().  Th=
at
clears DIG_PREFETCH_ENABLED while leaving DIG_PREFETCH_CHECKED set, and
subsequent file creations trigger FS_CREATE rather than directory
FS_ATTRIB, so prefetching stays disabled for the remaining 102 files.

Generating all digest lists in a separate loop before querying, as
prepare_prefetch() does, would ensure verif_data_prefetch() actually
exercises multi-file prefetching.

[ ... ]

> +static int verif_data_no_prefetch(struct _test_data_shared_data *self,
> +				  struct __test_metadata *_metadata)
> +{
> +	if (self->no_kprobe)
> +		SKIP(return 0, "kprobe-based verifiers not available");
> +
> +	return check_verif_data(self, _metadata);
> +}

[Severity: Medium]
Will the kprobe-based verifier and prefetch tests fail on 32-bit kernels
such as i386, powerpc32, and riscv32?

In tools/testing/selftests/digest_cache/testmod/kern.c (added in commit
"selftests/digest_cache: Add kernel module for selftests"),
kernel_post_read_file_hook() extracts enum kernel_read_file_id id from
security_kernel_post_read_file() using regs_get_kernel_argument(regs, 3).
Because parameter 2 is a 64-bit loff_t size, it occupies two 32-bit
argument slots on 32-bit architectures, so slot 3 reads part of size
instead of id and misses READING_DIGEST_LIST.

[ ... ]

> +	/* Do batch of get/put to test with concurrent requests. */
> +	for (i =3D 0; i < NUM_DIGEST_LISTS_PREFETCH; i++) {
> +		t_arg[i].suffix =3D i;
> +		t_arg[i].delay =3D rand() % 100000;
> +		t_arg[i].base_dir =3D self->base_dir;
> +
> +		ret =3D pthread_create(&t[i], 0, digest_cache_async_req,
> +				     &t_arg[i]);
> +		if (ret !=3D 0)
> +			break;
> +	}

[Severity: Medium]
Can running the verifier and prefetch tests trigger sleeping-in-atomic
splats on CONFIG_PREEMPT_RT kernels?

The kprobe pre_handler kernel_post_read_file_hook() in testmod/kern.c
runs with preemption (or IRQs) disabled and invokes prefetch_update(),
which acquires a regular spinlock_t (prefetch_lock), as well as
filename_update() and number_update(), which call
digest_cache_verif_set(..., GFP_ATOMIC) -> digest_cache_verif_add() to
perform slab allocations and acquire digest_cache->lock.  On
CONFIG_PREEMPT_RT, regular spinlock_t and slab local_lock_t map to
sleeping rt_mutex locks, so concurrent hits from prefetch_async can sleep
in atomic context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D19
