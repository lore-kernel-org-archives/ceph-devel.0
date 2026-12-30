Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798605139;
	b=P1CmS5r5J+yBRRDDk6IP2sMbjmW7aXRCt8jSGv9+l0jyTADKB9LmI4M2xbQE4QRaaNk1
	 BB2TDR71DoWpzGcVfa7KWTNsPOSPFLYd3mt1yHP7qyTsc8aFhfO7eUGk8UlOUTm8sFg2O
	 VIgh+DnALJdXHi1qBW+AtAcMgNDU0ke27zhhxPmolGDJWOi5MmhsFVW5ulBVXuKrQzUt0
	 w0HpCc4z/EeQXWJ2NAOsPGvI9s76cfYioEK8lCbUtMvfmGCz5Sw9tKG8Tbe6Ap4r23sCR
	 RJ6f1qAu746REiRuPJa3cDa5EACNYvmSLASKXMKhJnXH8b4Ma/kATm3Y1V9EGxCDhSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
	b=h60RpUmT3hV+1s1eYRNwvh9KTpfg+YmNTDPzpp2Mvr/67Yy3V/yTzmbx1ooNpHNz7Oba
	 5m+Co8UIK1xGBbmWwCMVN1/KB/qVFcyS0GYQLtUG5H0npx3BCD8Hdz9cXfh+5GhsqmCSR
	 zixP8mStmQ27HCjKPYB5H6qBU0Q/cZ3hrHtZ6aS4Pc7ubWX4JNHYCJPCT9kNJ0rvUIPmE
	 zr0qajYd+I95pBOVBCkq3oXZHp4QjJUvJCYqAhdgGUL0+hFkCENAqKHlN//ZlB/4mlBAG
	 Lo87Z4YsyPi4aVI7Mt7ldLQ+dZWgQBNdPmBzJUJdiYPDhAQ8F0DwrhAMPwmojxW1Iuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="MS0wg/Ri";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BDD606A682
	for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BDD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MS0wg/Ri
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce46f965939so1312908a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 20:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798605139; cv=none;
        d=google.com; s=arc-20260327;
        b=on6FACTOpNtcRkjBLZTaIwcyOYZVCFjhv+kqCYZo09YLScpwUoctEeHz4mZ0X+KgYT
         m+j4PqeCIl3Hw9DaKFxXSPa41g1pzWPgEqPq8WqjNLZ5NUEdNehCcsQhp4M4sTpKriXm
         oH5IleY1IrHnlLlQX80gHbTfTkpnozy2CqqEIXI8GAoQWrNO+tN/DARuv0kukmJ90Hg+
         GvxlnKvl+/P79nUThAgZpR5y1JXSW1IHaA6YsjjV6pcoXuacs1znCdyUwcG+w16e+J8O
         hf/1aAXUqr0eP6L+o5sYtQVWlI6Jx6pESomW1oxcdg7SwPpiAaxHc8I25FicmXZcBO9X
         2FQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        fh=NBiqYlWuHtF5y43ms9Q0pNRfa+oex9AJrTLG3ZjYDTg=;
        b=mvqn8mFo14K2tXnqZKiwSb/7huXYYfA/WP1aBuihucz84g/gHGHS1jMneqeB5/OASr
         lL7GlOxspTItEE23N1WhYH06s1LzQPTvgUX8iet4K6WovdKKS7CxMxa+jAAWqbTXlfvH
         bN3Az9QKYKLdWChtmcH+OU5KzpV1Imx8xrdXLEGS/Fbo5pKX4x+VQPd6+5++PbfH9VUM
         cU9OBPUbQ1cO6WSeGl5IxmJ+e9x46DVvo92TC2cl3tyNVCmQzCULOYfBx8SQWFoPjaMe
         EQoRgPHYksUEV49+6mYOzcCIvyfNdnkN/8qHxH/XXXjICeORpLELAho1kUmc+f2kss0G
         cLTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798605139; x=1799209939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=MS0wg/RiLQsHfFinDdkHbtlWs89hxb3Nh0ENrdpfmNnIhfJHAKfWyeCbl2kUX1QcOM
         r8cflWlqCgyfoE/oymU3hSr5HnHBS0Web85ElwUrWUksJRtg/YYlomeDpEbt6JDH0sxm
         ZuIyK2dZovXjiTClHTmZLRq0QWyIU3Af/QIvTMKN5Qj54OR1+6pSlpxYN01gjAsIZGMG
         IJiNzCX2g80wdwuKq8wE5vW/iT8GvwN5Sq+fEWWZEMjqHcPrDw6tzGJ+k0Fkjh8Pyt74
         F9K2od+ynbIuX/CVSA585AN6d8/rGm2M5/+d1O174q0xK1bTmLjrb1Z5M8gSrfDCuD7u
         Beog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605139; x=1799209939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=am6QUPLQrdEjignPuHyd+wBLQMy+HhlHUOQjUzW1cvZJN7qJ435hc98vfdF/trqaXv
         /Zhfh+EN4eylxh2Aoy/1MUEzswJQC5nVRah8N9zv9kx8UFT7cjxIzAMrCQ5dQ2JxuPW1
         boOFo1Sepsh3PINpH2ht+zzxFa82rkm+JJrosUhXI3bsWw5zh1DHv1o1KZy55VXM28/L
         YCCmEODTYTSkvCogQU1dEqohDBLLc/iO1/9ZVvE4pIBDtqYtdwov6/QGLbEYPE8GBnuA
         G+4TQKcPILML3ah95GFjhIKh9I+pU4j/TMYSYHbckl6tBK8hj8lz/oZE3MGpvCV8Cphr
         +NKA==
X-Forwarded-Encrypted: i=1; AL+hErG6tRSo+cxbvHB/l81EVTW6ojvf6QOvkzyzjqrmH0gEgENzFNVssDRFR2QagyhnPuro41UwYb3oX1Nm@vger.kernel.org
X-Gm-Message-State: AB4q+uGGm1cT1f3Zo77Nanj1Xo3iIsgMzlPL+bIcaLnixVw79ugzRuR4
	IdG4dvpFlnotojm5LbsEUupOD9r4Utylx/ij2xcD14dD7HwjNO8aMOTfYi9p+PfsoHLL87XUBiX
	HM1GetmA1yoZUbWuHsfnx/enAT1iFUsFJcAagEg5iSgpRSW+W6OtbSA==
X-Gm-Gg: AZFdTZfXZfwcVyXT3ArkRcErwzPmyTwrfGx/XqGALMjf4UUM59i3vE99hE+fH7Q2ii7
	CHc2F505ww16VrxZN+0Pd+X3a5Mg0zzJj0i2PoSbswJ23OAGIEvWXPB9EhTvck/2II7Vba6uhQy
	nb5lOQCdg9BLbgIjQp/KipYFEJ1+cW+W71wEWzINJtebprhcnazWa3M8yvt2thjP1NlUsozb+6s
	nqx4w6tasQkLRLbR74R++Pjg88Y5sUABd8wyJ+3kY/BkSgmdKXzGuEuNn4sNQrksQ0Je5/UD6Tn
	btpe5jJNE7ogpRUbY+yciLafd4XBNcMfsnGJOkeFT41vAiRaaRI4mA/xtx8jhT4wAazzkajgqLq
	6dgZ8N0qBxDxioncGVofsQUTsBxkv/D8X3O71kQb6KDu6tntkTon5IhCgT4iztKouL6msOiIri7
	o5kdctfDqf0hwpExjO8Lw/fGCcbH6BGEOUxlkzsq1NRO9MqpE7VQ==
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id
 98e67ed59e1d1-3bbbb6bbedamr19036341a91.57.1798605138611; Tue, 29 Dec 2026
 20:32:18 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
In-Reply-To: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 29 Dec 2026 23:32:05 -0500
X-Gm-Features: Aa3M54o5rF_YZ40u2vJLW42iJq_Pnb08pGNdhc0PzIj-yMDng9qxz7PRUmn0c1g
Message-ID: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security xattrs
To: xiubo.li@clyso.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:52=E2=80=AFPM Xiubo Li via B4 Relay
<devnull+xiubo.li.clyso.com@kernel.org> wrote:
>
> From: Xiubo Li <xiubo.li@clyso.com>
>
> ceph_security_xattr_wanted() and ceph_security_xattr_deadlock() take a
> set inode->i_security as "the LSM reads a security xattr of the inode in
> d_instantiate()". Only SELinux and Smack do that, but i_security is set
> as soon as any enabled LSM asks for an inode blob, and Landlock and the
> BPF LSM do so as well.
>
> With Landlock enabled and SELinux and Smack off, readdir therefore does
> not link a new inode to its dentry ("security xattr deadlock"), and the
> inode and its caps are dropped again. "ls -l" then has to look up every
> file and get its attributes from the MDS in separate requests. If another
> client has just written the files, those requests can also wait for the
> MDS journal, up to 5 seconds each on an MDS that does not flush it for
> them.
>
> Ask the LSMs with security_ismaclabel() whether the SELinux or the Smack
> label is in use. Nothing changes when one of the two is enabled.
>
> ls -lta (cold cache) of 1200 files of 4k, 3 seconds after another client
> created them. Ceph 18.2.8, SELinux and Smack off, 3 runs each, seconds:
>
>   MDS            LSMs                 without          with
>   18.2.8         landlock,apparmor    34.3 34.3 34.5   0.72 0.79 0.81
>   18.2.8 + fix   landlock,apparmor    4.2 4.5 8.4      0.62 1.45 1.53
>   18.2.8         apparmor (2 runs)    0.56 0.74        0.75 0.80
>
> "fix" is the MDS change that flushes the journal for such requests (ceph
> commit 483c915d482). With it, the number of requests drops from about
> 2530 to 1600.
>
> Number of the 300 new dentries that readdir skips, by enabled LSM:
>
>   LSMs                                without   with
>   SELinux (enforcing)                 300       300
>   Smack                               300       300
>   bpf,landlock,ipe (SELinux off)      300       0
>   bpf only                            300       0
>   landlock only                       300       0
>
> With SELinux in enforcing mode, a confined domain that may read only one
> of two file types got exactly the right 150 of 300 files, and EACCES for
> the others, with and without this patch. That was checked after readdir
> with a cold cache and after another client had changed the labels.
>
> xfstests (652 ceph and generic tests, 480 of them not run, KASAN and
> lockdep kernel) gave the same results with and without this patch, both
> with SELinux enforcing and with SELinux off. ceph/006 fails in all four
> runs. generic/030 failed once with "umount: target is busy", which also
> happens without this patch when several tests run in parallel (31 of 238
> runs without, 28 of 247 with it).
>
> Fixes: 315f24088048 ("ceph: fix security xattr deadlock")
> Reported-by: Zhipeng Li <qiuxinyidian@gmail.com>
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> This was found with "ls -lta" on a directory that another client had just
> filled: more than 30 seconds for 1200 files with Landlock enabled, less
> than a second with this patch.
>
> An LSM that isn't in the tree and reads its own security xattr in
> d_instantiate() is no longer covered by the workaround for the deadlock.
> In the tree only SELinux and Smack do that.
> ---
>  fs/ceph/xattr.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
> index 39634c777c4e..dc3a448eba7d 100644
> --- a/fs/ceph/xattr.c
> +++ b/fs/ceph/xattr.c
> @@ -1381,16 +1381,23 @@ static const struct xattr_handler ceph_other_xatt=
r_handler =3D {
>  };
>
>  #ifdef CONFIG_SECURITY
> +/*
> + * SELinux and Smack read the label xattr of an inode in d_instantiate()=
.
> + * A set i_security alone does not mean that: other LSMs, e.g. Landlock,
> + * attach a blob to every inode without using any security xattr.
> + */
>  bool ceph_security_xattr_wanted(struct inode *in)
>  {
> -       return in->i_security !=3D NULL;
> +       return in->i_security &&
> +              (security_ismaclabel(XATTR_SELINUX_SUFFIX) ||
> +               security_ismaclabel(XATTR_SMACK_SUFFIX));
>  }

Aside from the fact that there are other LSMs beyond SELinux and Smack
that rely on xattrs, we try very hard to abstract away individual LSM
details in the LSM framework, and I'm not sure this is a case where we
want to add an exception.  I'd much rather see us add a LSM API to ask
the framework if there are any LSMs that are enabled which use xattrs,
something like the following:

 bool security_inode_xattrs_used(void)
 {
   return (blob_sizes.lbs_xattr_count > 0);
 }

>  bool ceph_security_xattr_deadlock(struct inode *in)
>  {
>         struct ceph_inode_info *ci;
>         bool ret;
> -       if (!in->i_security)
> +       if (!ceph_security_xattr_wanted(in))
>                 return false;
>         ci =3D ceph_inode(in);
>         spin_lock(&ci->i_ceph_lock);
>
> ---

--=20
paul-moore.com
