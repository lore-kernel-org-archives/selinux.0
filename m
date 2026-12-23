Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036629;
	b=osCT3R4hYOD4VOb5bidPCGn8TRv1CwoJiIjIHyluGEiSJ4GhwhCMoZ0vhuEHI/mDZl9j
	 yGvguqfaJeX/B2mP4yqJZpqlgLj/4Fa6wOW23yyfVzjYz47HvRZLLn/bKxEIoNgHsdP6z
	 3bbzDPztiK97ojdS2RBr876Y8f5ngkMIWd3JriWbIDe20xH/F8NB1y8h4c4iF4vyxuMeR
	 R8jU3d8yZuawevPJS0s9AR2NssQz7KB16ylIe51qUlCoC5FsonSHIGTxr/Q3nbmPLPUm5
	 m3TZ0zImaCk8g6E+ZlfiCpMRBMto24c4rKcVXClBC0+3m7Wa91B/bbrCN407duUHpiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kVvrERlBcpOR+I7HzeQXHKnZcvG4aNm2o41T4p2Jmss=;
	b=jgugBRAHscmKPkeSRMArGFDt32njHumqcnte6VHI348J/FfaeDLStTS7BgNkMQWiAZIg
	 TD6Fo2MRh8hWoQycvPaeIq0XpnXj712u+AJ349haBcvCY1PhNgVqBgXlE6n4gGRYaVIO1
	 VOCpUnyjWk6/r34UMmT7F8zQcxQib6CBXUFdKTQbTDzkKM5AD8cLQBMUnt+uHWxeWke71
	 /fIua0Ta+iAKPwb6lWwkMIWo3HPIYt5Tt/S0M37CLbs1QgDPuqC8C/voM1Cx/j+DJmhme
	 Wuom1xYzfa1siLJQv+by07RLrshw0CW6Eh/YnC2KzMoGFraRgyRNCwowrA91tHTTcYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lime-technology.com;
	spf=pass smtp.mailfrom=lime-technology.com;
	dkim=pass header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=google header.b=XJp+bwTR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D01606A31F
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 14:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lime-technology.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lime-technology.com header.i=@lime-technology.com header.a=rsa-sha256 header.s=google header.b=XJp+bwTR
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c565597922so1508945e87.0
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 06:37:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798036627; cv=none;
        d=google.com; s=arc-20260327;
        b=R2OJZpx9dBYne1QVLNQYgfPHkDW3lQjAECH/+4k7uxv0pJu77XA/Q2vaG6JsXBzLnw
         N3oKyoUbWuwE/yNvun9npkYn00QMa9ybgiN++uIXAeMmpCf+hgjlQKf1XzwIs8WVXVp1
         ZoOa56TDVOLdRpQ8Eg4lYoAHby+P6YJlqryNuCptJg6vr0CM3d7BwiWyBnV7T/7zxAAF
         T/7oLHbr1TnpEXBoZGv+zTXt8mLaxMkZqrv9BX07PCO4nDjhquYDE8ucIdqbkiHrGRAS
         yEf7mVLN4eldquMeFxgHcK8InV9RCi7WaIiPL8istDav2lCCQ6BFiiT+hZ1IEjWSn1xM
         j73Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kVvrERlBcpOR+I7HzeQXHKnZcvG4aNm2o41T4p2Jmss=;
        fh=nOcPTm+jzSpUJDDJhvsoEQt/GcMQFmPB1BDsWNtwPZ8=;
        b=HFH00xaL3oYxUEQdIij3FKnKS7mcrhP/a/JnpL8u/bZdk7h04PZ8IusXixoFvagTTG
         M0PgK4aeYJQzhnYM3r/ey3InMfVT2LC8WDHmB3H6dVRgkdWKNovlsz63bGTwtkBlKkBn
         2pJOyDbd1xR01Fb4IGnM5kwBCSuAAo+5ro15GtiaxR0s1S426iwu6KblldtJS7Qr+q36
         GWhMOHEsVdS++4Se8dUtsVbp4n2Vd6sqSE03hvbNSRtVl8Gvw8oc83E5NzQEdDDsBC6K
         y4FpaycIf4wgD4j4JWX/lf1tKMzKcBbZ/gYPHMGbLgQSfRiQTDbl9WUzJ2jvak5SbRle
         Td5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lime-technology.com; s=google; t=1798036627; x=1798641427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVvrERlBcpOR+I7HzeQXHKnZcvG4aNm2o41T4p2Jmss=;
        b=XJp+bwTRwQrbOX1BR+jZ7hyVtfygmS1ZB2Ed5nlQdHFdNHbKSmPjm0deWdKP2coQPE
         yd2FrB+LgNmAkT1Jold+iCfbLfR16Jr37WGRD7wA/kK3P5Rmr7WdeJp7FZ56060Rq+PF
         6ugyz4gU3Q0QaFPCpwh7rdBX15qblWup8BjJ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036627; x=1798641427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVvrERlBcpOR+I7HzeQXHKnZcvG4aNm2o41T4p2Jmss=;
        b=NcIhgg0tfIbPqWY59idkT3CRQlfRky/YCEXEy/TfjtDI99dUUog8H9rD5RAy1mQ3eL
         s5Kq/vUHlclCCvpz8VOGnL9k35cKlRFA0tCWQhrgfSZQ4IxNNnUoA8qATG2ZRD6rPAOK
         dZ5UemhITkd727jbsfgA1SI/2NpNPt4gnWuJuKA9fW+BhWzHDuaCYI2qHTFmoRwl5iuO
         8kQiT1pp4GwdsQLgIKSL/b70YBF0idyIzYnwSeRThu2Hm4e8AKkbxPMJE2GAM3EgJFNB
         IjqmAEZB+dpFyShxgOLdxi4TkDl8BO63f3ZhD8aWrD/I5VXgc8XqLTjaSW/TAqWv58lZ
         CL1A==
X-Gm-Message-State: AB4q+uExpIu+LB0AWq6SFYxerQ60zTjNjoQhnCLRQtEV2ui+Mt7zQfAw
	/Usi7qQthhxd66DGW3In4PwUi1rnXbezDGvUU463A4WR0f6rlS47XHZOy9HFDN5Oni83iO+n8RX
	mbayordRoIw30z/BA0MFmwsrw6AZyyKrmUeWLOSDO+QboXf/iYGEQr3I=
X-Gm-Gg: AZFdTZcZ9H1zdTZ8Xiii1/w2fLsppZrxvV52B987xNx+im2370YnfwCaRFXqT+e59FT
	JPt00MwiVQvEuhjR0Q/9cKZJhhwu2jOg4fhPiPUJnNuc/MKsubswDnqiSqH1c9X+VsJtVSl9od4
	6HeH9T3DakReNN9OzWrivCyVKNYlCe70cP3hHtybDQGoLVjdfSuZ7FSOLZAe85H/jpktm3YUYUY
	JsHk4HCZ3RyqaW2vPVf5EoJtd9Fd4C5tai2wlhgZJyMkKfxJqMRcD9syHqvrXInU06HwR4S+Duz
	GxT00wcTUN4aIwGErTjtjwO0h4y+RPaes2JIrd801Ij8nPGrSxvj8on41XVraYNqQzbZQn8KrH2
	nDviH5emVC/Sz2BwJCwCexi4wGKW76FzNLizpX1YTy+tPyIzuWpls1A3kGKvN86/jQYYXD+I7yy
	BbyCY/xZUijtYAv6fUeb+jG7YqnuPnNxVL980TPIRSeLRecjlBLQ==
X-Received: by 2002:a05:6512:3d94:b0:5c3:a142:baac with SMTP id
 2adb3069b0e04-5c5a3d2b80amr1276898e87.55.1798036627135; Wed, 23 Dec 2026
 06:37:07 -0800 (PST)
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
 <CAEjxPJ70iFKLwN6NKmz=pFJhA9mmZCv2_fDDu4c6ngPz9sGYvg@mail.gmail.com>
In-Reply-To: <CAEjxPJ70iFKLwN6NKmz=pFJhA9mmZCv2_fDDu4c6ngPz9sGYvg@mail.gmail.com>
From: Simon Fairweather <simon@lime-technology.com>
Date: Wed, 23 Dec 2026 14:36:55 +0000
X-Gm-Features: Aa3M54oA4U1IexnHLDNf2mQdiEBpiGPJwQImpOSmJxZgvyfQ2MVS62423Hx9ORc
Message-ID: <CAPxC5eEiedraJOnVh-Fsv4VPHgwZuwRPkiSSQvHJWHvZo_juVQ@mail.gmail.com>
Subject: Re: [RFC PATCH userspace] libsemanage: restore final policy files
 after a failed reload
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:24=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Mon, Dec 21, 2026 at 3:51=E2=80=AFAM <simon@lime-technology.com> wrote=
:
> >
> > From: Simon Fairweather <simon@lime-technology.com>
> >
> > When the policy loader returns an error, semanage_commit_sandbox()
> > restores the previous active store and installs the final files from
> > the failed transaction again. The restored store can then disagree
> > with the policy that will be loaded at the next boot.
>
> Thanks for working on this. The problem is real: the second
> semanage_install_final_tmp() call installs from the final directory of
> the store, which still has the files of the failed transaction, and
> has done so since e37fa2f63be8 ("libsemanage: split final files into
> /var/lib/selinux/tmp").
>
> > Keep adjacent hidden hard links to the original final inodes. Restore
> > replaced paths, including their prior absence, before attempting to
> > reload the old policy. Keep any original that could not be restored
> > so a later commit reports the incomplete rollback.
> >
> > Add a regression with a private store and a stand-in loader. Check the
> > restored active and final policy, the restoration of a previously
> > absent file, and a later successful commit.
> >
> > Signed-off-by: Simon Fairweather <simon@lime-technology.com>
> > ---
>
> > diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanag=
e_store.c
> > index 8131918c..91691d47 100644
> > --- a/libsemanage/src/semanage_store.c
> > +++ b/libsemanage/src/semanage_store.c
> > @@ -1010,10 +1011,11 @@ int semanage_copy_file(semanage_handle_t *sh, c=
onst char *src, const char *dst,
> >                 retval =3D -1;
> >         }
> >
> > -       if (!retval && rename(tmp, dst) =3D=3D -1)
> > -               return -1;
> > -
> > -       semanage_setfiles(sh, dst);
> > +       if (!retval) {
> > +               if (rename(tmp, dst) =3D=3D -1)
> > +                       return -1;
> > +               semanage_setfiles(sh, dst);
> > +       }
>
> This is a change for all callers of semanage_copy_file() that the
> description does not mention: dst is no longer relabeled after a failed
> copy. It looks right to me, but please make it a patch of its own, or
> say why this patch needs it.
>
> > @@ -1978,10 +1980,91 @@ cleanup:
> >         return status;
> >  }
> >
> > +struct semanage_final_backup {
> > +       char *path;
> > +       bool has_original;
> > +       bool installed;
> > +       bool preserve_backup;
> > +};
> > +
> > +/* A prior rollback may have failed. Leave its backups in place and
> > + * refuse to publish new files over a store that may need recovery. */
> > +static int semanage_prepare_final_backups(semanage_handle_t *sh,
> > +                                         struct semanage_final_backup =
*backups)
> > +{
> > +       for (int i =3D 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
> > +               const char *dst =3D
> > +                       semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
> > +               const char *basename =3D strrchr(dst, '/');
> > +               char *path;
> > +               struct stat st;
> > +
> > +               assert(basename);
> > +               if (asprintf(&path, "%.*s/.semanage-rollback-%s",
> > +                            (int)(basename - dst), dst, basename + 1) =
< 0) {
> > +                       ERR(sh, "Could not allocate backup path for %s.=
", dst);
> > +                       return -1;
> > +               }
> > +               backups[i].path =3D path;
> > +               if (lstat(path, &st) =3D=3D 0) {
> > +                       errno =3D EEXIST;
> > +                       ERR(sh, "Final policy backup %s already exists.=
", path);
> > +                       return -1;
> > +               }
>
> A failed rollback is not the only way to get here. The backups exist
> from the first linkat() until the end of the commit, which includes the
> run of the policy loader, so a process that dies in that time leaves
> them behind: setsebool -P interrupted with Ctrl-C (semodule ignores
> the signal, setsebool does not), a package scriptlet that is killed, a
> power failure. After that every commit fails until somebody removes
> the hidden files by hand, and nothing tells them to.
>
> I tried it with a loader that kills the committing process: three
> .semanage-rollback-* files are left (file_contexts, policy.35,
> seusers), and the next commit and a forced rebuild both fail with
> "Final policy backup ... already exists". On main the next commit
> succeeds.
>
> I also do not think the refusal is needed for the case it is meant
> for. Every commit copies the policy, file_contexts and seusers of the
> store to the final directory and installs all of them
> (semanage_direct_commit()), so the next successful commit is the
> recovery, whether the leftovers come from a failed rollback or from an
> interrupted commit. Once that commit holds the active lock, the old
> backups are of no further use. So I would remove them there, with a
> warning, and go on. The error at the time of the failed rollback
> already tells the administrator what happened.
>
> Another way would be to keep the saved files in the final directory of
> the store, which is removed and created again for every transaction, so
> that nothing is ever left in /etc/selinux. That directory can be on
> another file system, so it would mean copies and not links.
>
> > diff --git a/libsemanage/tests/regression/test_final_rollback.c b/libse=
manage/tests/regression/test_final_rollback.c
> > new file mode 100644
> > index 00000000..bd85735d
> > --- /dev/null
> > +++ b/libsemanage/tests/regression/test_final_rollback.c
> > @@ -0,0 +1,198 @@
> > +/* SPDX-License-Identifier: CC0-1.0 */
> > +/* Author: Simon Fairweather <simon@lime-technology.com> */
> > +#ifndef _GNU_SOURCE
> > +#define _GNU_SOURCE
> > +#endif
> > +#undef NDEBUG
> > +#include <assert.h>
> > +#include <errno.h>
> > +#include <ftw.h>
> > +#include <limits.h>
> > +#include <stdio.h>
> > +#include <stdlib.h>
> > +#include <string.h>
> > +#include <sys/stat.h>
> > +#include <unistd.h>
> > +#include <selinux/selinux.h>
> > +#include <semanage/semanage.h>
> > +#include "semanage_store.h"
> > +
> > +static char root[] =3D "/tmp/semanage-final-rollback-XXXXXX";
> > +static char policy_root[PATH_MAX];
> > +static char extra_policy[] =3D "(type rollback_test_t)\n"
> > +                            "(filecon \"/run/semanage-rollback-test\" =
file "
> > +                            "(system_u object_r test_t ((s0) (s0))))\n=
";
> > +
> > +static int remove_entry(const char *path, const struct stat *sb, int f=
lag,
> > +                       struct FTW *ftw)
> > +{
> > +       (void)sb;
> > +       (void)flag;
> > +       (void)ftw;
> > +       return remove(path);
> > +}
> > +
> > +static void make_path(const char *relative, char *path)
> > +{
> > +       assert(snprintf(path, PATH_MAX, "%s%s", root, relative) < PATH_=
MAX);
> > +}
> > +
> > +static void write_file(const char *path, const char *contents)
> > +{
> > +       FILE *file =3D fopen(path, "w");
> > +
> > +       assert(file);
> > +       assert(fputs(contents, file) >=3D 0);
> > +       assert(fclose(file) =3D=3D 0);
> > +}
> > +
> > +struct contents {
> > +       char *bytes;
> > +       size_t length;
> > +};
> > +
> > +static struct contents read_file(const char *path)
> > +{
> > +       struct contents contents;
> > +       FILE *file =3D fopen(path, "rb");
> > +       long length;
> > +
> > +       assert(file);
> > +       assert(fseek(file, 0, SEEK_END) =3D=3D 0);
> > +       length =3D ftell(file);
> > +       assert(length >=3D 0);
> > +       assert(fseek(file, 0, SEEK_SET) =3D=3D 0);
> > +       contents.length =3D length;
> > +       contents.bytes =3D malloc(contents.length + 1);
> > +       assert(contents.bytes);
> > +       assert(fread(contents.bytes, 1, contents.length, file) =3D=3D
> > +              contents.length);
> > +       assert(fclose(file) =3D=3D 0);
> > +       return contents;
> > +}
> > +
> > +static int matches_file(const char *path, const struct contents *expec=
ted)
> > +{
> > +       struct contents actual =3D read_file(path);
> > +       int equal =3D actual.length =3D=3D expected->length &&
> > +                   memcmp(actual.bytes, expected->bytes, actual.length=
) =3D=3D 0;
> > +
> > +       free(actual.bytes);
> > +       return equal;
> > +}
> > +
> > +static semanage_handle_t *begin(int reload)
> > +{
> > +       semanage_handle_t *sh =3D semanage_handle_create();
> > +
> > +       assert(sh);
> > +       semanage_set_create_store(sh, 1);
> > +       semanage_set_reload(sh, reload);
> > +       semanage_set_check_contexts(sh, 0);
> > +       semanage_set_store_root(sh, "/store");
> > +       semanage_select_store(sh, "rollback-test", SEMANAGE_CON_DIRECT)=
;
> > +       assert(semanage_connect(sh) >=3D 0);
> > +       assert(semanage_begin_transaction(sh) >=3D 0);
> > +       return sh;
> > +}
> > +
> > +static void disconnect(semanage_handle_t *sh)
> > +{
> > +       assert(semanage_disconnect(sh) >=3D 0);
> > +       semanage_handle_destroy(sh);
> > +}
> > +
> > +static void setup(void)
> > +{
> > +       char path[PATH_MAX], loader[PATH_MAX];
> > +       FILE *conf;
> > +
> > +       assert(mkdtemp(root));
> > +       make_path("/etc", path);
> > +       assert(mkdir(path, 0700) =3D=3D 0);
> > +       make_path("/etc/selinux", path);
> > +       assert(mkdir(path, 0700) =3D=3D 0);
> > +       make_path("/etc/selinux/rollback-test", policy_root);
> > +       make_path("/loader", loader);
> > +       write_file(loader, "#!/bin/sh\ncd \"${0%/*}\" || exit 1\n"
> > +                          "echo load >> calls || exit 1\ntest -f allow=
\n");
> > +       assert(chmod(loader, 0700) =3D=3D 0);
> > +
> > +       make_path("/etc/selinux/semanage.conf", path);
> > +       conf =3D fopen(path, "w");
> > +       assert(conf);
> > +       assert(fprintf(conf,
> > +                      "module-store =3D direct\ndisable-genhomedircon =
=3D true\n"
> > +                      "[load_policy]\npath =3D %s\nargs =3D $@\n[end]\=
n"
> > +                      "[sefcontext_compile]\npath =3D /bin/true\nargs =
=3D $@\n[end]\n",
> > +                      loader) > 0);
> > +       assert(fclose(conf) =3D=3D 0);
> > +       assert(semanage_set_root(root) =3D=3D 0);
> > +       (void)selinux_policy_root();
> > +       assert(selinux_set_policy_root(policy_root) =3D=3D 0);
> > +}
> > +
> > +int main(void)
> > +{
> > +       semanage_handle_t *sh;
> > +       struct contents old_policy, old_contexts, old_active, calls;
> > +       char *policy, *contexts, *active;
> > +       char path[PATH_MAX];
> > +
> > +       setup();
> > +       sh =3D begin(0);
> > +       assert(semanage_module_install_file(sh, "test_handle.cil") >=3D=
 0);
> > +       assert(semanage_commit(sh) >=3D 0);
> > +       policy =3D strdup(
> > +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KE=
RNEL));
> > +       contexts =3D strdup(
> > +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_FC=
));
> > +       active =3D strdup(semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE=
_KERNEL));
> > +       assert(policy && contexts && active);
> > +       disconnect(sh);
> > +       old_policy =3D read_file(policy);
> > +       old_contexts =3D read_file(contexts);
> > +       old_active =3D read_file(active);
> > +
> > +       sh =3D begin(1);
> > +       assert(semanage_module_install(sh, extra_policy, strlen(extra_p=
olicy),
> > +                                      "extra", "cil") >=3D 0);
> > +       assert(semanage_commit(sh) < 0);
> > +       disconnect(sh);
> > +       make_path("/calls", path);
> > +       calls =3D read_file(path);
> > +       assert(calls.length =3D=3D strlen("load\nload\n"));
> > +       free(calls.bytes);
> > +       assert(matches_file(active, &old_active));
> > +       assert(matches_file(policy, &old_policy));
> > +       assert(matches_file(contexts, &old_contexts));
> > +
> > +       /* A failed transaction must also restore the absence of a file=
. */
> > +       assert(unlink(contexts) =3D=3D 0);
>
> Both failures in the test come from the loader. A case where a file
> cannot be installed after others have been replaced would cover
> semanage_restore_final() for a partial install, and a case with a
> leftover backup would pin down whatever is decided for that.
