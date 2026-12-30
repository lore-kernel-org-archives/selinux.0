Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798589702;
	b=wO1K4bJwCAtB1GyugWle8Yj8nVEdL9TuQnW0LVb4fjxVb9Dy3cjmgutqFxZ0rMIe7dIh
	 cs/pmJwmyY9YCzXPsTTO5vysX4s4FLhHtJ/y/xGmCas74BxCVc9kSJoPad76k0JGd7MQc
	 Op0OJQY7V0fnGyzOrjn6yKxf2jAIgAyR9fTTvliO80Y2TF8PL/+D7VjBwwMJ3vnYElRGT
	 8RsaLhx65Yqx0tLZFyXUqzvrcjz3wAkBsRwZOOtl8O3BtyKO8IN7ib+2TPkP6jf+BMTiG
	 4KJDTV1HB4YDm3OHY2oEPVp0oIcq5XtoKx8XSJhVe/0ZbW09Q9lso1vhxTIQPl8nuyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ib10FJFKbWiL1MLiggRyoshcSVjnXrP7bBBL4cGEH7Q=;
	b=S4Z4OuS+WlocJdmkOUfATrb3plAPZNccjkILHAmwAc6edocNMgsZ8Qc5RXndJt+T1fGh
	 chUpDSEiSYxb6m8wE56NOWjeP/Vbx9CIixFMx+bIqp9QWDWRr/tlWTMtwom58Oi3XrqLo
	 R31crjN9kkH+o7+3f1GHQOeMiAtLsu3wS/Ge0mw1KU33Jtpo5dMZLm1SiE1CE8vdkCIQY
	 aBVM+cMq5MZsdbSe1se+Il6wI+zevAjgnFhCxNgnKJKyeuoIvLjMCY3VJDkBowAZ03Gj0
	 +LvRoD9MC6cW4OJyI4HI+itQx2XAU2eGpFlw4ymw9ibsWgZn9w6NO7vGEFgo2YcQOfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZidbVJJv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99373606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 00:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99373606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZidbVJJv
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b922b10020so56449227b3.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:15:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798589700; cv=none;
        d=google.com; s=arc-20260327;
        b=Ha7OdiLXNkEUrzEc8fMFXcHUXvhlN5Yu572euFXoC1G9GpRRaxyvhmrEd1lgCXuqZX
         oV8Zm5c0YOPed4Wl2qp7cQhC/qevfsnpq1YbPM92RqRSPzw3WJf9Y3eCYYG/Z/FId6cy
         Jr+rcCDFwAz8Wea9iojDIKlBwRZs82J7D4fnq2DTfFzYHOhVjWKQ/vUUz1MU5AY1WLMv
         tQdWO4VflH7P/7UbU1jGmL4J61WMKpJRISJ9+dghrUeXgZHKXqDzzp47w34OGcXwuo4C
         TX87wi5VvklzkX+X/4pHX7bobP4PAWVHHp7tvzkbZ/mO60lgXEtA3Ejdn4wSBnhpKZph
         llXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ib10FJFKbWiL1MLiggRyoshcSVjnXrP7bBBL4cGEH7Q=;
        fh=VWwbX+H1Sc8ilbX5LEN836EN17/lKaPP6kwZv2JuZcs=;
        b=RWHEvuO2QM0sWOShDq8RNumXBOsDtULVgALooF9oyBajd6D8BMz3RQk4U2/nrhTn4k
         M9m0Hv9n9bhyJHn3ilUSTnuBlx7CZhM955426vraAFcYAQ8yq0L9z/pMdn0MAjsMqXo0
         wO3WvU2Vr9Mcpw5RdGND2ni4v4wL3zIBy1xQbgg5BfPSbpH6rHO4Z0NP+rCZQW7BeTNX
         OlaYHhvrtprfwTsIWlKAVUavfLEYEiQdgYeC8hcTvoiICDYizOLp33bIGBkLmbeCXzwg
         h+OTf8WeG94nXIg9fEZwlRQFquXnJLMqJWm5OHx9r7xtz4gU0jpOt60HOQelQKdZJr9Q
         9MNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589700; x=1799194500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ib10FJFKbWiL1MLiggRyoshcSVjnXrP7bBBL4cGEH7Q=;
        b=ZidbVJJvpnm0EaRMwl20k77d6Z2Z6BZidU/9leeJDdllG07X+wz+N2YRS3rqs4J8VZ
         qyesUqF7RvtnA7fPxa4IWBcm1v7GvtOev9TvuNrNS/la0sHNNi3RsrBxuQIEOuK8h4T0
         ISlgmHVKSIwF3t1nL0d3tCXKbPQEXULMFzpZwsv/wVJbDmPeO36Z+K9bpWUMXZEZA5zm
         xpz7pxAP2FefPT56GZdaMerFWYwroylVcAXjwRa77xccUQz/jqLOXghm52Jnq23KxmN2
         GVCj5WI1zxMmrQBqfSUJK7nuBjFgd8HFwE3agY+Do29E0APbolB/3oXF0ZrlL/n6PQ+s
         tEEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589700; x=1799194500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib10FJFKbWiL1MLiggRyoshcSVjnXrP7bBBL4cGEH7Q=;
        b=fdFh7mn/vqRHgNYZHQ8KZi7Hm2RSgHxhfLxhrdaLvNu5fYfiUsAsIYaVjkcIrERjPD
         lRQ3wo8gSCRo8x9A/HmGsiT++EPx9O5Zyh70El2B/6p3SVEoPYFRu9Ha7lNWShf8PoEa
         buip3J1SDDV/URbRItuRh3+kmE9lY6nWqexgVFsrCSTiKDFBL8bxh2zAiG6HOIn413Bm
         BZxoXMnyXyh6AWNDSSmGtwYtm3afufRMXChKctiCrIKBMOpIQ7pBUiQq9v5ubEbZPUoq
         yKPQAcP5SvkCHKHP9LifFWq97FQ3jmh4tP747qQHdDJv/eI0nx7NuR2a9oB/Iu/pf0r8
         Uckw==
X-Gm-Message-State: AB4q+uFfHVAOYWDk/Tpwp1vGshq2uQ89IL5UerOzDqITXtppJGrYq7iu
	n0tcjTLSeQcmz7J5eGDedEH0E/EGbeuC9gdAUYMUqeZeRilwejHr6cONOa4806nE15kTLCTap3U
	obWKXXvblrspVYwseQTiEze0K28K/GnvJ+W3iVDg=
X-Gm-Gg: AZFdTZd5PCfR4IqKyh8zUqJi6FOdJy1kkFzOgo/BgkH2m2j6oGkh7YfT9wTwOVNTqy4
	hnYuoPq4j5NOoxPE1BsoOicrGVvSeTG6BikmBdxijSRdQ1/GmZu2e2Ksdc1d34TAsAAH87lEjQ3
	mb9bYbef4kFdPw/W2uO/eXt7ElrBx57ItlEtuu26MymjYnsyPmSrnNU4VH1Zob4AZv3a6a19TQH
	U5oQkdArkz0k1HRgLB70nI3kwQaybLaQKHrs6Bpy77pdgWst2xjGwckP4J5Y9S6JGBB4kbovaCr
	Z8BAWBE2CNSvRU91oXx5nVSdeSyPQ5Zy0VHq0STTh15JH6lKFRUnccU+t/9ZRAtrcm9mIjvfJ4b
	epQMXiO6Nnv1WEfsZTcVFHc1+AkLtKs9FqgFScQgBznrf/dh5uQ/rADy8yPTI8cSMlekQQomOLH
	HevgtVnqh9KKXwgDMU6iZN7Yn6DHFqfooqwuO4gmn8mKSwmJFBs158BBsv4NJu/pkD+Ncny/9O5
	f91GMs+Rg==
X-Received: by 2002:a05:690c:c10e:b0:8b9:93:f64b with SMTP id
 00721157ae682-8b9191eee09mr69520367b3.21.1798589700181; Tue, 29 Dec 2026
 16:15:00 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pjdld58gz13.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb> <pjdecb0gwyi.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
In-Reply-To: <pjdecb0gwyi.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 29 Dec 2026 19:14:49 -0500
X-Gm-Features: Aa3M54oPg-HAOF3wo9_v1mlXNUXhPFOcBhHDFmSKFBK5o1IlYXj-cvsNSkGv3dk
Message-ID: <CAEjxPJ6LcyHE49rgeg8MVT+eDkr0pRbR7ctZBiZYEy6cmCLvPA@mail.gmail.com>
Subject: Re: ANN: SELinux userspace 3.12.2
To: Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:14=E2=80=AFAM Petr Lautrbach <lautrbach@redhat.co=
m> wrote:
>
>
> corrected subject
>
> Petr Lautrbach <lautrbach@redhat.com> writes:
>
> > Hello!
> >
> > The 3.12.2 release for the SELinux userspace is now available at:
> >
> > https://github.com/SELinuxProject/selinux/wiki/Releases
> >
> > https://github.com/SELinuxProject/selinux/releases/tag/v3.12.2
> >
> > I signed all tarballs using my gpg key, see .asc files.
> > You can download the public key from
> > https://github.com/bachradsusi.gpg
> >
> > This is a bug fix and hardening release. It has one new library functio=
n and
> > a few small additions to existing commands, but many tools and compiler=
s are
> > stricter than before. Please read the first section before upgrading.
> >
> > Changes that may need action
> > ----------------------------
> >
> > Policy that is now refused:
> >
> > - checkpolicy, checkmodule: an optional block in the else branch of ano=
ther
> >   optional block is refused. Its rules took effect whether or not that =
else
> >   branch applied. Rewrite such policy, and recompile, repackage and rei=
nstall
> >   modules that were built from it: existing binary modules keep these r=
ules.
> >
> > - checkpolicy, checkmodule, secilc: an allowxperm/allowx rule whose set=
 of
> >   extended permissions is empty is refused. The rule used to be dropped=
, which
> >   allowed every ioctl or netlink message instead of none.
> >
> > - checkpolicy, checkmodule, libsepol: type bounds that form a loop or h=
ave
> >   more than three types above a type, the limit of the kernel, are refu=
sed,
> >   also when a binary policy or module is read.
> >
> > - checkpolicy, checkmodule, libsepol: neverallow rules are checked more
> >   completely, so violations that were accepted are now reported: for a =
type
> >   that is written after -self in a target set, as in { lib_t -self key_=
t },
> >   and for the other targets of a rule whose target set has self.
> >
> > - checkpolicy, checkmodule, libsepol: conflicting type transitions are =
found
> >   in any order of the rules and in either branch of a conditional. A ty=
pe
> >   that is allowed more under a boolean than the type that bounds it is =
refused
> >   also if the parent has a dontaudit or other rule for that access ther=
e.
> >
> > - checkpolicy, checkmodule, libsepol: a permissive or neveraudit statem=
ent in
> >   an optional block has no effect if the block is disabled, and an opti=
onal
> >   block that requires a role or a user is disabled if no enabled block
> >   declares it. Types that were permissive, and rules that were in the p=
olicy,
> >   only because of this are no longer.
> >
> > - semodule_link, libsepol: a role attribute that two modules declare is
> >   refused, as a type attribute already is. Declare it in one module and
> >   require it in the other.
> >
> > - secilc, semodule: CIL policy with any of the following is refused. Mo=
st of
> >   it was compiled without a message, into a policy that could not be lo=
aded or
> >   that differed from the source:
> >   - conflicting userlevel or userrange statements for a user, or a defa=
ult
> >     level outside of the range of the user
> >   - a context with categories outside of the range of its user, unless =
its
> >     role is object_r
> >   - the same type rule under two different booleanif conditions
> >   - fsuse rules with different behaviors for one filesystem
> >   - a filecon for any file type beside one for a single file type and t=
he same
> >     path, also if their contexts are the same
> >   - constraints that compare levels in a policy without MLS, that have =
l1 on
> >     the right side, or that use dom, domby or incomp against a name
> >   - a permissionx range with its ends swapped, an empty string where a =
name is
> >     needed, or a netifcon for "*" or "?" alone
> >   - a macro or block that "in after" adds to a macro, a tunable after a=
 nested
> >     tunableif, or a declaration in an optional block of a macro that ha=
s the
> >     name of a parameter of the macro
> >   - more than 65535 types and attributes
> >
> > - checkpolicy, checkmodule: added a warning for type sets that only exc=
lude
> >   types, such as { -foo }, which are empty and do not mean ~foo. With -=
E it is
> >   an error.
> >
> > Labeling and home directories:
> >
> > - genhomedircon no longer takes these directories for home directories =
or for
> >   parents of home directories, and prints a warning for most of them:
> >   - a parent directory inside of a tree that the policy labels, e.g.
> >     /var/www/html
> >   - the home directory of a user, because the home directory of another
> >     account is inside of it
> >   - the home of a login that is itself a parent of home directories, su=
ch as
> >     /home
> >   - the home of a member of a mapped group, if the policy has a file co=
ntext
> >     for it, as for service accounts
> >   If a site relies on such a parent directory, name it with HOME=3D in
> >   /etc/default/useradd or make it equivalent to /home with
> >   "semanage fcontext -a -e /home DIR".
> >
> > - The digests that restorecon -D and setfiles -D store now depend on th=
e order
> >   of the file context entries and on <<none>> entries. Most of the stor=
ed
> >   digests no longer match, so the first run with -D after the upgrade c=
hecks
> >   all files again.
> >
> > - Regenerate file_contexts.bin files with sefcontext_compile, or rebuil=
d the
> >   policy with "semodule -B". Files compiled by earlier releases can sti=
ll be
> >   read, but may miss a match for some expressions, and files compiled b=
y
> >   libselinux 3.8 to 3.11 lose the speed of precompiled expressions.
> >
> > - setfiles -r: a root directory that cannot be resolved is now a fatal =
error.
> >
> > - setfiles, restorecon, fixfiles: a directory excluded with -e or in
> >   fixfiles_exclude_dirs is now also excluded if its name leads through
> >   symbolic links, contains "//" or, in fixfiles_exclude_dirs, contains =
blanks
> >   or globbing characters. Only links of root or of the caller that no o=
ther
> >   user can replace are followed; a warning is printed for others.
> >
> > Logins and roles:
> >
> > - getseuserbyname(3), getseuser(3): fail instead of using the default m=
apping
> >   if seusers, the group database or the logins directory cannot be read=
. A
> >   user who has no entry of their own can then be unable to log in, e.g.=
 while
> >   a network service that provides groups is unavailable. Login programs=
 need
> >   permission to search the logins directory.
> >
> > - newrole: if standard input is not a terminal, the command is started =
without
> >   a controlling terminal, so that /dev/tty is not available to it. newr=
ole now
> >   refuses a terminal that is not open for both reading and writing, or =
whose
> >   name is not a plain path in /dev.
> >
> > Exit statuses and output that scripts may depend on:
> >
> > - fixfiles: exits with the status of setfiles or restorecon in all mode=
s. It
> >   exited with 0 after a failure in most of them.
> > - getdefaultcon: exits with 0 on success and 4 on failure. It was the o=
ther
> >   way round for a failed lookup.
> > - restorecon -c: counts the files of all pathnames, not only of the las=
t one.
> > - sandbox: exits with 128 plus the signal number if a signal ended the
> >   command.
> > - secil2conf, secil2tree: exit with an error if an input file cannot be=
 read.
> > - mcstransd: exits with an error status when it fails.
> > - semodule_package: fails if an input file is a pipe with data. It was =
taken
> >   for an empty file and left out of the package.
> > - semodule: refuses a priority (-X) that is not a number from 1 to 999.=
 Values
> >   such as 65636 or 4O0 were taken for another priority.
> > - semodule, semanage: removing or disabling the last enabled module is =
now an
> >   error. It was ignored and reported as success.
> > - setfiles, restorecon: control characters in file names are printed as=
 a
> >   backslash and three octal digits, also in the system log.
> > - sestatus: prints "unknown" values on the standard output again.
> > - audit2allow -d: only reads audit records from the kernel log, and no =
longer
> >   lines with "avc:" that programs have written there themselves.
> >
> > Configuration that takes effect again:
> >
> > - semanage.conf: the programs of [verify linked] sections are run again=
 when
> >   the policy is linked, and the commit fails if one of them fails.
> > - semanage.conf: when policy-version is lowered, the installed policies=
 of
> >   higher versions are removed, as one of them would have been loaded in=
stead
> >   of the new policy. The commit is refused if there is one in
> >   /usr/lib/selinux.
> > - /etc/selinux/config: SELINUX=3D is accepted with blanks before it and=
 in lower
> >   case, as SELINUXTYPE=3D is. Such a line was ignored and the system ca=
me up in
> >   permissive mode; it now comes up in the mode that the line names.
> >
> > Packaging:
> >
> > - libsemanage: links with libpcre2-8, which is a new build dependency.
> > - libsemanage: added the function semanage_fcontext_set_subs() with the=
 symbol
> >   version LIBSEMANAGE_3.12.2. The semanage command and the seobject Pyt=
hon
> >   module of this release need it, so update them together with libseman=
age and
> >   its Python bindings.
> > - newrole, run_init, load_policy: DESTDIR is no longer compiled into th=
e
> >   directory of the message catalogs.
> >
> > Other user-visible changes
> > --------------------------
> >
> > - semanage boolean: added -d/--delete again, to remove the local custom=
ization
> >   of one boolean.
> >
> > - semanage import: all lines are parsed before anything is changed, and=
 if the
> >   import fails later, the customizations that it has deleted are put ba=
ck.
> >
> > - semanage import: login mappings can name SELinux users that are added=
 by the
> >   same import, "boolean -D" resets the active values, and the changes a=
re
> >   written to the audit log.
> >
> > - semanage export: also writes <<none>> file contexts and the SELinux u=
ser of
> >   a file context, quotes login names with blanks, and writes the stored=
 value
> >   of a boolean and not one that was only set for the time being.
> >
> > - semanage user -m: keeps the level and the prefix if they are not give=
n. They
> >   were set to s0 and "user".
> >
> > - semanage: -m changes the local record if there is one, so that what w=
as
> >   customized before is kept.
> >
> > - semanage fcontext: -d deletes the record that the options name if a p=
ath has
> >   both a file context and an equivalence. File contexts for a path that=
 has an
> >   equivalence, and equivalences with white space or with a "*" that is =
not a
> >   whole path component, are refused, as they had no effect or broke lat=
er
> >   commands.
> >
> > - semanage boolean -S: no longer changes the booleans of the running po=
licy
> >   when another store is given.
> >
> > - semanage, libsemanage: a change of a file context equivalence is part=
 of the
> >   transaction. It is no longer applied if the commit fails, and no long=
er lost
> >   if two commands run at the same time.
> >
> > - libsemanage: if a commit fails, the installed policy, file contexts a=
nd
> >   seusers files are put back, and not only the module store.
> >
> > - libsemanage: a change of an SELinux user is refused if it leaves a lo=
gin
> >   mapping with a range that the user does not have. It was accepted, an=
d the
> >   next rebuild of the policy failed.
> >
> > - libsemanage: login mapping audit records are sent when the change is
> >   committed, with its result, and not when it is requested.
> >
> > - libsemanage: setsebool -P and semanage boolean no longer reset other
> >   booleans that were changed while they ran.
> >
> > - semodule --refresh: notices changes of handle-unknown, expand-check,
> >   multiple-decls and optimize-policy in semanage.conf. The first --refr=
esh
> >   with the new library links the policy once more.
> >
> > - semodule: can be interrupted while it waits for the lock of the polic=
y store
> >   (regression in 3.12).
> >
> > - fixfiles: -N and -B, and the bind mounts of -M, honor fixfiles_exclud=
e_dirs.
> >
> > - fixfiles: a full relabel uses the file contexts of both /etc/selinux =
and
> >   /usr/lib/selinux, as restorecon does.
> >
> > - fixfiles -M: shows which file system is being relabeled. The progress=
 is
> >   shown as a percentage for each file system, as it is by setfiles and
> >   "restorecon -x" for the root of a mount.
> >
> > - setfiles: an empty string as the spec_file stands for the default fil=
e
> >   contexts, as restorecon uses them.
> >
> > - setfiles, restorecon -x: label all files of an overlayfs mount, not o=
nly the
> >   directories, if its layers are on different file systems.
> >
> > - setfiles, restorecon: "*" and ".*" no longer match "." and "..", whic=
h
> >   relabeled the parent directory.
> >
> > - libselinux: file context lookups that differ from those of 3.7 and ea=
rlier
> >   are corrected: the last of several entries for a literal path is used=
, a
> >   later entry overrides a matching <<none>> entry, and expressions with=
 an
> >   optional separator or an alternation at the start are always found.
> >
> > - restorecond: uses new file contexts after they have changed, and noti=
ces
> >   when restorecond.conf is replaced by a rename.
> >
> > - sandbox: -Y implies -X. "sandbox -Y" alone used the wrong type and ex=
ited at
> >   once with the policy of some distributions.
> >
> > - sandbox -X: in a Wayland session, programs are directed to the X serv=
er of
> >   the sandbox (regression in 3.12).
> >
> > - sandbox, seunshare: the sandbox has a /proc of its own PID namespace,=
 where
> >   the policy allows to mount it. Ctrl-C ends the sandbox again, and SIG=
TERM,
> >   SIGQUIT and SIGHUP end it with all its processes.
> >
> > - newrole: restores the label of the terminal when a signal ends it.
> >
> > - open_init_pty: passes the end of its input on to the program, restore=
s the
> >   terminal when a signal ends the program, and can be run with its outp=
ut
> >   redirected.
> >
> > - chcat: names that stand for several categories, users and files with =
more
> >   than 25 categories and files above s0 are handled.
> >
> > - mcstransd: starts if an Include line matches no file, and handles bas=
e
> >   classifications, modifiers, white space and several domains of setran=
s.conf
> >   as documented.
> >
> > - audit2allow, sepolgen: know the newer file permissions and the messag=
es of
> >   newer kernels, see rules in conditional blocks and access that interf=
aces
> >   grant through attributes, and only suggest an interface that adds wri=
te
> >   access to a denied read if no other one matches.
> >
> > - sepolicy generate: a single port above 1023 that has no type gets a t=
ype of
> >   its own, as a lower one does, instead of access to all unreserved por=
ts.
> >
> > - sepolicy gui, system-config-selinux: ask before SELinux is disabled,
> >   schedule a relabel when it is enabled, do not change the policy type =
without
> >   a relabel, revert only the selected boolean, and show errors that wer=
e
> >   hidden.
> >
> > - dbus, system-config-selinux: work if the configuration file is only i=
n
> >   /usr/lib/selinux.
> >
> > - secilc, secilcheck: read CIL from a pipe, which was taken for an empt=
y file.
> >
> > - secilcheck: warns of a neverallow rule on an attribute without types.
> >
> > - checkpolicy, checkmodule: -U is applied to a binary policy or module,=
 whose
> >   value is otherwise kept.
> >
> > - libsepol: neverallowxperm rules are no longer reported as violated if=
 an
> >   allowxperm rule outside of the conditional already limits the access.
> >
> > - libsepol: added a warning for a type that is allowed extended permiss=
ions
> >   that the type that bounds it is not.
> >
> > - Extended many manual pages, among them restorecon(8) and setfiles(8) =
on
> >   digests, newrole(1) and securetty_types(5) on terminals, sandbox(8),
> >   seunshare(8), semanage-import(8) and selinux_status_open(3).
> >
> > Changes for applications that use libselinux
> > --------------------------------------------
> >
> > - selinux_set_mapping(3): the documentation no longer advises to call t=
he
> >   function again from a policy load callback. It is not thread-safe and=
 should
> >   be called once, during startup.
> >
> > - selinux_check_access(3), selinux_check_passwd_access(3): allow unknow=
n
> >   classes and permissions in permissive mode, also if the policy has
> >   deny_unknown set, as the kernel does.
> >
> > - string_to_security_class(3): sets errno to EINVAL only if the policy =
does
> >   not define the class, and otherwise to the error of the lookup.
> >
> > - selinux_raw_context_to_color(3): fails with ENOENT if mcstransd is no=
t
> >   running, as documented. It returned the context as the color.
> >
> > - context_new(3): refuses a context that ends after its role.
> >
> > - matchpathcon(3): fails for a path that may exist but cannot be resolv=
ed.
> >
> > - selinux_restorecon_xattr(3): does not follow symbolic links. Call
> >   realpath(3) first if they should be resolved.
> >
> > - selinux_status_updated(3): repeats callbacks that have failed, and re=
ports
> >   each change of the enforcing mode, whatever the mode of the AVC is.
> >
> > - Translations of mcstransd are kept for at most a second, so that
> >   long-running programs notice a change.
> >
> > - get_ordered_context_list(3), get_default_context(3) and related funct=
ions:
> >   fail if a context cannot be checked for another reason than the conte=
xt,
> >   instead of leaving it out or returning the failsafe context.
> >
> > - The Python function selinux.install() only relabels what it has moved=
, not
> >   the whole destination directory.
> >
> > Other fixes for regressions in 3.12
> > -----------------------------------
> >
> > - setfiles -r: accepts a root directory that is a relative path or cont=
ains a
> >   symbolic link, "//" or "/./".
> > - setfiles, restorecon, restorecond: work under a seccomp filter that r=
efuses
> >   openat2(2), as in some containers.
> > - libsemanage, semanage: work with a store that has a local record for =
port 0,
> >   and can delete it.
> > - libsepol/cil: compile policies of more than about 524,000 statements.
> > - libsemanage: do not use the parent of the target of an equivalence fo=
r a
> >   single home directory as a parent of home directories.
> > - libsemanage: do not hang if a module compiler writes its output while=
 it
> >   reads its input.
> > - libsemanage: several fixes for ro-store-root.
> > - libselinux: fix a crash at the exit of programs with several threads.
> > - semanage: refuse equivalences with "*" that libselinux does not accep=
t
> >   (bsc#1297098).
> > - libsemanage: fix the build with musl.
> >
> > Other bug fixes
> > ---------------
> >
> > - checkpolicy, checkmodule, libsepol: permissive and neveraudit stateme=
nts,
> >   ranges of users, and required roles and users honor disabled optional
> >   blocks.
> >
> > - checkpolicy, checkmodule: bounds of a type that is named by an alias,
> >   defaults of booleans that are declared after a require statement, nlm=
sg
> >   ranges and named type transitions for self are compiled as written.
> >
> > - libsepol: many fixes for the conversion of modules to CIL (semodule -=
i of
> >   .pp files, checkpolicy -C, checkmodule -C). Among others, the types o=
f a
> >   role that excludes a type were lost, the wrong branch of a disabled o=
ptional
> >   block was written, and similar module names could give conflicting na=
mes in
> >   CIL.
> >
> > - libsepol, libsepol/cil: many fixes for policy.conf output (checkpolic=
y -F,
> >   secil2conf) and for the CIL trees that secil2tree writes.
> >
> > - libsepol/cil: context rules that differ only in their categories, and
> >   genfscon rules that differ only in the file type, are no longer taken=
 for
> >   duplicates.
> >
> > - libsepol/cil: genfscon and netifcon patterns are ordered so that the =
most
> >   specific one is used.
> >
> > - libsepol/cil: fixes for templates in inherited blocks, in-statements =
for
> >   disabled optionals, macro arguments, copied classes, deny rules and
> >   tunables.
> >
> > - libsemanage: genhomedircon reads /etc/login.defs, /etc/default/userad=
d and
> >   /etc/shells as other programs do, uses all members of a mapped group,
> >   matches file contexts as libselinux does, and does not fail if a name
> >   service is unavailable.
> >
> > - avcstat: reads the statistics of all CPUs.
> >
> > - matchpathcon -V -f: verifies against the given file.
> >
> > - semodule_unpackage: creates or empties the file for the file contexts=
 if
> >   the package has none.
> >
> > - libsemanage: records and numbers that could not be read back, or that=
 were
> >   silently cut off, are refused.
> >
> > - Added a large number of regression tests. "make test" now also covers=
 dbus,
> >   gui, mcstrans, policycoreutils and restorecond.
> >
> > Security/hardening changes
> > --------------------------
> >
> > - sandbox, seunshare: hardened against programs in the sandbox. A progr=
am can
> >   no longer answer the question whether to save a file, have files copi=
ed into
> >   a later sandbox through a symbolic link that it left in a -H, -T or -=
R
> >   directory, open the temporary directories to other users, or change t=
he
> >   permissions of a file that is saved. With
> >   -M, -X or -Y, its processes end with the sandbox. -W and -P only moun=
t
> >   sockets.
> >
> > - newrole: the name of the terminal and the contexts in audit records c=
annot
> >   be used to forge fields, and a command run by "newrole -l" cannot use=
 a
> >   terminal that was neither checked nor relabeled.
> >
> > - unsetfiles -r, restorecon_xattr, selinux.chcon() in the Python bindin=
gs: a
> >   user who can change a tree that is being processed can no longer redi=
rect
> >   them to files outside of it with a symbolic link.
> >
> > - restorecond: refuses paths with "." or ".." components, so that a hom=
e
> >   directory from a directory service cannot have other files relabeled.
> >
> > - restorecon: customizable types are honored if the process runs low on=
 file
> >   descriptors, and an interrupted run does not leave a digest that hide=
s files
> >   which still have to be relabeled.
> >
> > - audit2allow -R -M, sepolicy interface -c: build in a private director=
y, so
> >   that files that others have placed in the current directory are not u=
sed.
> >
> > - audit2allow, sepolgen: names taken from audit messages cannot turn of=
f
> >   comments in the generated policy.
> >
> > - genhomedircon: an account from a directory service with a home direct=
ory
> >   such as /home, or below a directory that the policy labels as a tree,=
 no
> >   longer changes the labels of the files of others there.
> >
> > - libselinux: user names that look like a group entry ("%name") or like
> >   __default__ do not match these entries of seusers.
> >
> > - libselinux: errors in class lookups and at program start are not take=
n for
> >   an unknown class or for a system without SELinux.
> >
> > - mcstransd: clients that do not read their responses or stay connected=
 can no
> >   longer block others.
> >
> > - libsepol: refuse type bounds that loop when a policy is read, which
> >   exhausted the stack, and fix several memory errors after failed alloc=
ations.

Security advisories fixed by this release can be found via:
https://github.com/SELinuxProject/selinux/security/advisories?query=3D3.12.=
2

There were a few follow-up issues discovered after release that are
now fixed on main.
