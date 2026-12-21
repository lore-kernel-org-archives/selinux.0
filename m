Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866685;
	b=XTWv/rNrWMk79bCKJpqn8FDrgc4U5nr4Xw/5wtz0vVn6xpeRFusFlBFuRm4a95ECynWc
	 lco6HB48PmbSgbOcNULzkcAA3QlavMnnSGCtKXzKTAyqyFWNAtLQINWa67897WFJEFhiF
	 Tt2PkSycpnwLkY4OauwlAMJs4n/7BcBJgD4HYxuNM34WzUvLLXbT7XBY39BvbWQin4xb7
	 RV4AYhA9SN7Mz2EALR4TPpTIO9+252T4hqzZb4L9XbozEUc3bioV8m8XndUP2bU1lWVcR
	 BOtdsFH0bOweJT5VQLYKlhy3V/x/84Hw6FjsZdmsZ54JHkat6EfWe/cuWF9FkGEQxHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mSEYPURVtjPMDdRsf0jdpxtolot88yZn8gZJNz+oTac=;
	b=1XbAvGzIpCH9Q9DAgzbBxJ0KWo+4KX8TeaZHJnvjsSrDm48Teket8A6jSIAvHV2tSd0S
	 bR9BHq8pAcSJG2pmNGJ4YxzgjYZ+V3tXYwgHpRE3hg1YCkSvMZDyhd62md4AFGxb8J56c
	 lKcqKgpLjOoYpvc5LfeyxClXSzHCwgS2RNr67VGvf43pEMCbvSjyYDfa7kFTAYKTgT8YQ
	 8vAQA4xWjU9asuAyZpP4dXyTLzLihqw2UuxDtveoTmqz39UugGbuRlJ1syMCAmiHOE+jP
	 UNAeJMpnyMWKlQdRSwOFrJO0DOBa+ZnrkCNVwg6KedFxSCQ+p4Hm/thFFDKOi8HJk1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6oRwinf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406A7606A31A
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 15:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6oRwinf
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8fc7740fcso10811867b3.2
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 07:24:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797866684; cv=none;
        d=google.com; s=arc-20260327;
        b=e5smdj8R9xcfFS6Lw87XfOUXxyxXOXZaqDvQ4/rOluk7HVFHMpupwpSp7McAwYW+sb
         fKLqw2b1LyXWqgYNJ6L+y5wost0sZjx09NK7TH1rhttPuD0/31vHmEaut7kLjXUXJ3kK
         Kj1vE9gS264wojlLF9i7O4Ft/M3zj3BXXmlwpPONaKorgT8WEICOG/6DIIej2tZRkB2u
         TxsD/BPZZiNJomVZA2HHGorMwnJIjBhr9C2r7GOaTY3ri1jR2AmdiT/x+8AgU8nrr8tR
         rDNYTNnh1ur46s9/12MS4ZMpj348YOcirHDdye5VeswLPUx9Vx1bkKcIfgFEM8Kx/Tu6
         GvzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSEYPURVtjPMDdRsf0jdpxtolot88yZn8gZJNz+oTac=;
        fh=gAZif8QxGMb+s9lb4yUD0hWAFDTUbWsmr3hlnkcs60g=;
        b=HisEi8Vqi4SHwWnD6M09qF7K2b2HWVdPPf6tSmlE6UNnqT8BNUyEkUE8DpwBladn6W
         w3L70pUD7FrY8JPckzMCmZAjcrKhBY1Z1HQ174jehLuNi4LNcuuWn3DS8XCii8nzxaMd
         Kl9GsQnN4+747EydJ5Wy4eIgdUukNjFoJLum/biuJMzJNw+80wOm8wKn/41TLaQoZxSq
         GAcXZiSzBMTRWTigvhpHbTeeZYQV6SAvJPiH6suIPKdGrQklEnnLLnJlZ1ve4Ft357+F
         cRkQpWIjaeQLKiDi+Y44wgWJcVBp1xXx9dX5m9tmt3Rrg959qxLD8kRqSxXLM3a5FTdu
         zyTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866684; x=1798471484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSEYPURVtjPMDdRsf0jdpxtolot88yZn8gZJNz+oTac=;
        b=s6oRwinfr6Hool/erS6A1i8Ye98r7zpeqnk12yFzNHJJdWhAEBtXXwJMeyaJambA0m
         oOldILYy1b6eON6W/OA98JoUkS2XPwacdGmij27pG3AA0S4r0uIE0Fn2g7qGfa4QSAQK
         8HiibnP/eKMWmWASPeho2teUHNYbU5IbUREnTlyBUsf/OLdcwGc1Z4TD+qVd/znBBoc5
         Ok1uIE401EuMhrwBBgo/NefUeK5BgjUDSfH42k+EEgji0zdj+TGK/TiqaiCQo8khVKCa
         p7AL7TWkRG07BezRM7S0lowW7+a72bOqHESF66h/OCaxqNzvm0YfAFjPsTddwu+rVkwe
         s6+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866684; x=1798471484;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSEYPURVtjPMDdRsf0jdpxtolot88yZn8gZJNz+oTac=;
        b=AjN9xtrq4qZ/VRjgmUtwJvbjSSV2WliOP0XO43VkbQZGqWeqj82P4K7GBd9pJZxZQC
         1ZlGCT0Gf9W4AkDOD9wdzqJB8l3JHouJQltz84Msdbl/z5Vs3QIinfLTZWHim0F9rCf6
         DeVvEi3aEYg/azwQPL7pYNrn1kbdibTzRWf3boSGwqEpSihm7F9g1LBxNu3yBl5Yvf/o
         FHJJwylfWxTJEznTf9PhBfIcyFRqZ3renuQCpri58xILQHw98dZ43dyxMOyZgyUzxSL+
         ExNTSIvyWJ5C/y8yfgV6SJaCgEn4H/I4TyK98h0dSF5CzlD5Y2xcQkqXB+LXbo7HFb5H
         L8jg==
X-Gm-Message-State: AB4q+uGn0Dh/LAtYCGGDwtYGk1knA4KGw/6oJuJaDotah5YZbyK2AMw8
	lazieXf0AR0OvO2fyI6WQ3AXMubNHrTgjdy0cjLebK+TKW5xm63cLKRF6EsRtGkfqpkjBsPyC5e
	914yw1un2WcKEihkUoEcPWvrzVRzaGy0kAdiEPsQ=
X-Gm-Gg: AZFdTZdvLf0pptGiBXhSKULCzA9UPRiGdELRu621kgjFWp5DIJf1DLlF3rSpUzgZU8/
	b1Y00DuH3w8LH5fQphsbWkZpmCqgA5oQw2MYi9QmsK4Izi+KVybkC9JUR8gN0RdRbt7Ut3vpsar
	rvDoXCsb+dIvJ27XPPhq9JihmBSEb7Bf6zsIfDWyKo1KhBtysSvzjCO1WqX/Ttb3KkKVpTKcfKp
	rUAkUvk+xd60ICjZr0SwehGR0agpGpS9/ZQn7c+hLrM+dMdkfOnd309Mlrb+8cwFg9eySIyjT+L
	GFFSrUys45B7FHBPoYvLftbXR+1aSTePSz4djJrQ7LMDGXuiHcpGaTEsE45m720DGtYmMk4N7DZ
	CnvF6PFzLchriya4YdtIutC8LQZ/ESreXW93glO8tSCtCg3AOopt7GzsxYT1bbk7z+sRMByoxag
	xZKSTh+YBSRky6t+TIrSEFg9ynIFq/H/HaxMrzMHIyodsXd7neNrREl18fQXBoLIi7JQ7n3yyvG
	VS+vSWvDw==
X-Received: by 2002:a05:690c:a202:10b0:8b5:61d:f3f6 with SMTP id
 00721157ae682-8b8e4e36fefmr16196377b3.43.1797866684172; Mon, 21 Dec 2026
 07:24:44 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010101a297cc5886-c0311165-7058-4211-b00b-7e2bc32a84f8-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a297cc5886-c0311165-7058-4211-b00b-7e2bc32a84f8-000000@us-west-2.amazonses.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 21 Dec 2026 10:24:32 -0500
X-Gm-Features: Aa3M54pzucRWgrr02X0DcoY0E95oIpkXdhWBEMn-fnDjH5HR-vQcSuNqv9x2kpc
Message-ID: <CAEjxPJ70iFKLwN6NKmz=pFJhA9mmZCv2_fDDu4c6ngPz9sGYvg@mail.gmail.com>
Subject: Re: [RFC PATCH userspace] libsemanage: restore final policy files
 after a failed reload
To: simon@lime-technology.com
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:51=E2=80=AFAM <simon@lime-technology.com> wrote:
>
> From: Simon Fairweather <simon@lime-technology.com>
>
> When the policy loader returns an error, semanage_commit_sandbox()
> restores the previous active store and installs the final files from
> the failed transaction again. The restored store can then disagree
> with the policy that will be loaded at the next boot.

Thanks for working on this. The problem is real: the second
semanage_install_final_tmp() call installs from the final directory of
the store, which still has the files of the failed transaction, and
has done so since e37fa2f63be8 ("libsemanage: split final files into
/var/lib/selinux/tmp").

> Keep adjacent hidden hard links to the original final inodes. Restore
> replaced paths, including their prior absence, before attempting to
> reload the old policy. Keep any original that could not be restored
> so a later commit reports the incomplete rollback.
>
> Add a regression with a private store and a stand-in loader. Check the
> restored active and final policy, the restoration of a previously
> absent file, and a later successful commit.
>
> Signed-off-by: Simon Fairweather <simon@lime-technology.com>
> ---

> diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_=
store.c
> index 8131918c..91691d47 100644
> --- a/libsemanage/src/semanage_store.c
> +++ b/libsemanage/src/semanage_store.c
> @@ -1010,10 +1011,11 @@ int semanage_copy_file(semanage_handle_t *sh, con=
st char *src, const char *dst,
>                 retval =3D -1;
>         }
>
> -       if (!retval && rename(tmp, dst) =3D=3D -1)
> -               return -1;
> -
> -       semanage_setfiles(sh, dst);
> +       if (!retval) {
> +               if (rename(tmp, dst) =3D=3D -1)
> +                       return -1;
> +               semanage_setfiles(sh, dst);
> +       }

This is a change for all callers of semanage_copy_file() that the
description does not mention: dst is no longer relabeled after a failed
copy. It looks right to me, but please make it a patch of its own, or
say why this patch needs it.

> @@ -1978,10 +1980,91 @@ cleanup:
>         return status;
>  }
>
> +struct semanage_final_backup {
> +       char *path;
> +       bool has_original;
> +       bool installed;
> +       bool preserve_backup;
> +};
> +
> +/* A prior rollback may have failed. Leave its backups in place and
> + * refuse to publish new files over a store that may need recovery. */
> +static int semanage_prepare_final_backups(semanage_handle_t *sh,
> +                                         struct semanage_final_backup *b=
ackups)
> +{
> +       for (int i =3D 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
> +               const char *dst =3D
> +                       semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
> +               const char *basename =3D strrchr(dst, '/');
> +               char *path;
> +               struct stat st;
> +
> +               assert(basename);
> +               if (asprintf(&path, "%.*s/.semanage-rollback-%s",
> +                            (int)(basename - dst), dst, basename + 1) < =
0) {
> +                       ERR(sh, "Could not allocate backup path for %s.",=
 dst);
> +                       return -1;
> +               }
> +               backups[i].path =3D path;
> +               if (lstat(path, &st) =3D=3D 0) {
> +                       errno =3D EEXIST;
> +                       ERR(sh, "Final policy backup %s already exists.",=
 path);
> +                       return -1;
> +               }

A failed rollback is not the only way to get here. The backups exist
from the first linkat() until the end of the commit, which includes the
run of the policy loader, so a process that dies in that time leaves
them behind: setsebool -P interrupted with Ctrl-C (semodule ignores
the signal, setsebool does not), a package scriptlet that is killed, a
power failure. After that every commit fails until somebody removes
the hidden files by hand, and nothing tells them to.

I tried it with a loader that kills the committing process: three
.semanage-rollback-* files are left (file_contexts, policy.35,
seusers), and the next commit and a forced rebuild both fail with
"Final policy backup ... already exists". On main the next commit
succeeds.

I also do not think the refusal is needed for the case it is meant
for. Every commit copies the policy, file_contexts and seusers of the
store to the final directory and installs all of them
(semanage_direct_commit()), so the next successful commit is the
recovery, whether the leftovers come from a failed rollback or from an
interrupted commit. Once that commit holds the active lock, the old
backups are of no further use. So I would remove them there, with a
warning, and go on. The error at the time of the failed rollback
already tells the administrator what happened.

Another way would be to keep the saved files in the final directory of
the store, which is removed and created again for every transaction, so
that nothing is ever left in /etc/selinux. That directory can be on
another file system, so it would mean copies and not links.

> diff --git a/libsemanage/tests/regression/test_final_rollback.c b/libsema=
nage/tests/regression/test_final_rollback.c
> new file mode 100644
> index 00000000..bd85735d
> --- /dev/null
> +++ b/libsemanage/tests/regression/test_final_rollback.c
> @@ -0,0 +1,198 @@
> +/* SPDX-License-Identifier: CC0-1.0 */
> +/* Author: Simon Fairweather <simon@lime-technology.com> */
> +#ifndef _GNU_SOURCE
> +#define _GNU_SOURCE
> +#endif
> +#undef NDEBUG
> +#include <assert.h>
> +#include <errno.h>
> +#include <ftw.h>
> +#include <limits.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/stat.h>
> +#include <unistd.h>
> +#include <selinux/selinux.h>
> +#include <semanage/semanage.h>
> +#include "semanage_store.h"
> +
> +static char root[] =3D "/tmp/semanage-final-rollback-XXXXXX";
> +static char policy_root[PATH_MAX];
> +static char extra_policy[] =3D "(type rollback_test_t)\n"
> +                            "(filecon \"/run/semanage-rollback-test\" fi=
le "
> +                            "(system_u object_r test_t ((s0) (s0))))\n";
> +
> +static int remove_entry(const char *path, const struct stat *sb, int fla=
g,
> +                       struct FTW *ftw)
> +{
> +       (void)sb;
> +       (void)flag;
> +       (void)ftw;
> +       return remove(path);
> +}
> +
> +static void make_path(const char *relative, char *path)
> +{
> +       assert(snprintf(path, PATH_MAX, "%s%s", root, relative) < PATH_MA=
X);
> +}
> +
> +static void write_file(const char *path, const char *contents)
> +{
> +       FILE *file =3D fopen(path, "w");
> +
> +       assert(file);
> +       assert(fputs(contents, file) >=3D 0);
> +       assert(fclose(file) =3D=3D 0);
> +}
> +
> +struct contents {
> +       char *bytes;
> +       size_t length;
> +};
> +
> +static struct contents read_file(const char *path)
> +{
> +       struct contents contents;
> +       FILE *file =3D fopen(path, "rb");
> +       long length;
> +
> +       assert(file);
> +       assert(fseek(file, 0, SEEK_END) =3D=3D 0);
> +       length =3D ftell(file);
> +       assert(length >=3D 0);
> +       assert(fseek(file, 0, SEEK_SET) =3D=3D 0);
> +       contents.length =3D length;
> +       contents.bytes =3D malloc(contents.length + 1);
> +       assert(contents.bytes);
> +       assert(fread(contents.bytes, 1, contents.length, file) =3D=3D
> +              contents.length);
> +       assert(fclose(file) =3D=3D 0);
> +       return contents;
> +}
> +
> +static int matches_file(const char *path, const struct contents *expecte=
d)
> +{
> +       struct contents actual =3D read_file(path);
> +       int equal =3D actual.length =3D=3D expected->length &&
> +                   memcmp(actual.bytes, expected->bytes, actual.length) =
=3D=3D 0;
> +
> +       free(actual.bytes);
> +       return equal;
> +}
> +
> +static semanage_handle_t *begin(int reload)
> +{
> +       semanage_handle_t *sh =3D semanage_handle_create();
> +
> +       assert(sh);
> +       semanage_set_create_store(sh, 1);
> +       semanage_set_reload(sh, reload);
> +       semanage_set_check_contexts(sh, 0);
> +       semanage_set_store_root(sh, "/store");
> +       semanage_select_store(sh, "rollback-test", SEMANAGE_CON_DIRECT);
> +       assert(semanage_connect(sh) >=3D 0);
> +       assert(semanage_begin_transaction(sh) >=3D 0);
> +       return sh;
> +}
> +
> +static void disconnect(semanage_handle_t *sh)
> +{
> +       assert(semanage_disconnect(sh) >=3D 0);
> +       semanage_handle_destroy(sh);
> +}
> +
> +static void setup(void)
> +{
> +       char path[PATH_MAX], loader[PATH_MAX];
> +       FILE *conf;
> +
> +       assert(mkdtemp(root));
> +       make_path("/etc", path);
> +       assert(mkdir(path, 0700) =3D=3D 0);
> +       make_path("/etc/selinux", path);
> +       assert(mkdir(path, 0700) =3D=3D 0);
> +       make_path("/etc/selinux/rollback-test", policy_root);
> +       make_path("/loader", loader);
> +       write_file(loader, "#!/bin/sh\ncd \"${0%/*}\" || exit 1\n"
> +                          "echo load >> calls || exit 1\ntest -f allow\n=
");
> +       assert(chmod(loader, 0700) =3D=3D 0);
> +
> +       make_path("/etc/selinux/semanage.conf", path);
> +       conf =3D fopen(path, "w");
> +       assert(conf);
> +       assert(fprintf(conf,
> +                      "module-store =3D direct\ndisable-genhomedircon =
=3D true\n"
> +                      "[load_policy]\npath =3D %s\nargs =3D $@\n[end]\n"
> +                      "[sefcontext_compile]\npath =3D /bin/true\nargs =
=3D $@\n[end]\n",
> +                      loader) > 0);
> +       assert(fclose(conf) =3D=3D 0);
> +       assert(semanage_set_root(root) =3D=3D 0);
> +       (void)selinux_policy_root();
> +       assert(selinux_set_policy_root(policy_root) =3D=3D 0);
> +}
> +
> +int main(void)
> +{
> +       semanage_handle_t *sh;
> +       struct contents old_policy, old_contexts, old_active, calls;
> +       char *policy, *contexts, *active;
> +       char path[PATH_MAX];
> +
> +       setup();
> +       sh =3D begin(0);
> +       assert(semanage_module_install_file(sh, "test_handle.cil") >=3D 0=
);
> +       assert(semanage_commit(sh) >=3D 0);
> +       policy =3D strdup(
> +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KERN=
EL));
> +       contexts =3D strdup(
> +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_FC))=
;
> +       active =3D strdup(semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_K=
ERNEL));
> +       assert(policy && contexts && active);
> +       disconnect(sh);
> +       old_policy =3D read_file(policy);
> +       old_contexts =3D read_file(contexts);
> +       old_active =3D read_file(active);
> +
> +       sh =3D begin(1);
> +       assert(semanage_module_install(sh, extra_policy, strlen(extra_pol=
icy),
> +                                      "extra", "cil") >=3D 0);
> +       assert(semanage_commit(sh) < 0);
> +       disconnect(sh);
> +       make_path("/calls", path);
> +       calls =3D read_file(path);
> +       assert(calls.length =3D=3D strlen("load\nload\n"));
> +       free(calls.bytes);
> +       assert(matches_file(active, &old_active));
> +       assert(matches_file(policy, &old_policy));
> +       assert(matches_file(contexts, &old_contexts));
> +
> +       /* A failed transaction must also restore the absence of a file. =
*/
> +       assert(unlink(contexts) =3D=3D 0);

Both failures in the test come from the loader. A case where a file
cannot be installed after others have been replaced would cover
semanage_restore_final() for a partial install, and a case with a
leftover backup would pin down whatever is decided for that.
