Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476155;
	b=McqsOpGY/euYxLbwvBEVQpSdgH1Xyb//sO7xK7EDdJOSqM7otizJU/o3zPvFzORFT9qc
	 F648J4qYYeD7G6ROR/2UdDqFWLEuVan9P3qgeM/rSaZr09A+hVO8+FemYZQGQXmg6rMQe
	 /OgP5LGJJqn8M3Iu9LM1bpe2RY1dapOVNjLT3YeUmuTy9/eF2OpcmiupVBVn/wpwY61e6
	 ljfhEyu4xFikhMaAwE+0dq0dUUgfL0wKqR2hnLHCRX/I6gNpK+8GE0ENbV+BSErtjE+0J
	 3STruwfILyt/zGbZfCJTriULakLLBGPhdlHIBwXaPiPhfpuNv5pAEwLv8CgH2N7Xc7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
	b=D5271m8puwBbG1LIrsE6hj+9EvZIuwqjfDwNp7sZSd5SSGcnnpI2KHWerOcKURfVFLXA
	 MFYhrP5QzHcYJYDa8X+ikwmctm8Mj+9dvrAZ5fwWUGDt0vgunmznWTo/sW/L+qRelNCw2
	 WUe0LlIcuqGDXTka70BIPKTxRNVzymcsKYa0B6xJLUMn0blmQiy8b8JaHDrmGvr4jfCaG
	 VybHEwynCqNB5+fi02meJ6ZJeWsjCZpS+hml5XhFw9XdX5yEsgL1MBM5LFNiiXEEVSPKI
	 4imDlnPKIGxObez7XPm/6Nt6oc4VtKRz4vCgZRLyn9bOa/coUDpPdZ+iUjkTvNXLurA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46295606A337
	for <ceph-devel@vger.kernel.org>; Sat,  5 Dec 2026 13:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46295606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2359457a12.3
        for <ceph-devel@vger.kernel.org>; Sat, 05 Dec 2026 05:09:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476152; cv=none;
        d=google.com; s=arc-20260327;
        b=eeIVrjybhrXgTpgOky24O5Qu7MC7u1KoJGQuvfqWRrS9qoEABdhOt3dQ7hEbRNtWSR
         qaGkaNEvHcgmsl53d5muL15aX3xJlBjIscWb8NA2U5KwltWAR4KGNIEZePP9sks8Ps23
         AppcePzfOawTdPq/lQivcdVw3z22q/m5ZeuJcy0omae6Lpx26ArX2rTe0bhXNPn4mnNV
         vy6b+R9O7yUd8yR2BZF8JK31xpitjHMkkgTrJbbXM3jPHS0VlEHB+8hmVKk3DSs8A/MZ
         YNuWCtuLUVxzQVaUyR6jZeRe65FJpRtZp0lRQCxIJ4rmU3wX2fxlmu8x7CjE8rrZrLQ4
         /EBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        fh=/FUoumZ8ecEICQXElMOemuATczRw/iyu6OxVCAZdciU=;
        b=hmh/noB29hlY1SzAIqp1N8oS1a6AoZo5HqRIayCNkOAscgJdoZAig+fGExVustDz9c
         i5SmEzT14Xh97MMtnLdNcnG8noLmIrsiLz9O7Y9WLHofu+b0FrDbolbh4PCbefcBKcmd
         rryAzbUo9BK3EfJlTcTfFARINQaQntkv0toxC1pj1YDKqDWh5fI8+Lw1RZPblIsqC76h
         Tpg0KGMMV6LXAU++P60OjTPzmtZjmd1LzcOfZB/NkXw0snJhyk2QG8g7ulVKK2zEybgN
         ti7oMJhni8pgkB+O+b/qBgw76+uTsVLUmR12G8akzBTPx81urX9JxKc6T331N8rx82FV
         YZaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796476152; x=1797080952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=Ta2nassIEdi7HnTaSzJTFdkais7EhO3XHBoxdKUi4EbiXEsyIDTldB2XiQZFLExMaN
         TixOsv6WtjVJ4QqrlTk8Rz16Gj10NgKnvyuY5oITnJrSCloRm/7a1taTaSH/xhc4ESfE
         2vysi9JkN9BjdF/Y8ZwC7p8BCyGXa16Y4wdoUPlTORGhsmgRaDoc5jMT6qi7zKSIuYlJ
         SIu5MsnMz0pMz+xIprjziPmLsoOHDMYrro2xdCt1fODyH6xrer2+PITkpGcHL6Y15btU
         ZYQJ3Coce74w1roObR3nBLN5jxYmdPPhY5KLYiqOLGOjOAlZFLc0ybnZoBS8AH+QLtiQ
         vHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476152; x=1797080952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=qfFuwoN5fpVlbpmhnS71+jW36KInRVCRhWL+WbIgPWrXf/B9XzvaZOqVZlpF85hH2H
         L84rpPxLCd0cQJ1N08yu7NHCW86GGGuNGVq0FuWre1fseFedG4nCsIcpNCiRX4a0pmEk
         +QudjmmaXYR3Op/Cg/HrcuIT4TDhmSi0okCinDyNVDq1pYQuH/QgWPTs7Crbiabt8cdh
         6G2tWCAGXzeoyJqLFbjmw2YOrFHJngQhklKIgbPi1kPfNsv/nPyTzNcILEmT6cbNJpY9
         35Ru7jQBAIdT6GiGSQGTNEQgMdUbujuBraabH77+wXkiO3BVLW9pWgDcsM+zXlWmcTMB
         99XQ==
X-Forwarded-Encrypted: i=1; AL+hErHc0juQj367PWR1Han7Jmwl9xqG1Bau7sk3MGVmppDUzXlVq9cHCHsJUWX+FYehTBQEj0OS3GURJ33w@vger.kernel.org
X-Gm-Message-State: AB4q+uESUiiw89JIrWGPuZXN8VVTyZt/HzheP9EWYwrMAYptTS+01zkS
	wSuqRiFIonbCnJjc4WdPxx+WJYDIjPyJW8SAQbwN51ZzWfmy66aWpfzunKoaTXma8ddsAvhjohm
	c8RkXgfYjQmjnLME2wPYovaOLL0ZdXsplo3KvOyH5bQ==
X-Gm-Gg: AZFdTZe19NzK6/8wfecPySWRY63rvDRUICHmQWT86F1djk7O3ua9jE6P8Uw5rhKKCkR
	//Ajnct9zkCFEkw2TGPe4XqeHdLZ0YuphiaFou9x5Ea57/ULm8MY++dYz/Zz6pcGrsvXh/4d03X
	PANKA8j/kB19uCvPTifJ2YBtInuPW81neRnIbj7xfTm6ViuXdTVC+1Aop4jlSy2YPtWVj8etVcQ
	4lCf6BuTV1j4U1Omm9MIxM2lvlN+AUZAna1GBBBzOE61+d6+w87heBrpQMJHU3ZlB3yceo21Pdo
	n5hehZe3sZt5nqTMVblD01M4FL7SBeDEUmtSGmQhw7pUVSQtR801VYGK9RtrIkSlB4iqdxUjpck
	T2ogdDn+4zrSvzerUDdvrVpsJh0H1LwwvWyJzwAZ9VLtCR1yl/vTjF55fuWpmWHkuNuU8vCgk90
	UGwmKpoxmm8MSK+jyi7H0CeQVrv5I=
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id
 4fb4d7f45d1cf-6bcc1641c61mr3696996a12.11.1796476152513; Sat, 05 Dec 2026
 05:09:12 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204184500.1685696-1-praneethb2002@gmail.com>
In-Reply-To: <20261204184500.1685696-1-praneethb2002@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 5 Dec 2026 14:09:00 +0100
X-Gm-Features: Aa3M54pql7fw_85xoE7PdzqwLyxtR5nmxcokJRgGAyfPFdFdbIErHWOA2LNOmlI
Message-ID: <CAOJNxR+e2NMFHTGL_WgHDqqQwddHai1=XkURtr0O5=Z0UdoSGw@mail.gmail.com>
Subject: Re: [PATCH] ceph: Hold s_mutex while waking up session caps in check_new_map()
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Max Kellermann <max.kellermann@ionos.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

Good catch.

The fix looks right, and I could reproduce the problem.  The changelog
could say how the race happens, though, since check_new_map() holds
mdsc->mutex across wake_up_session_caps() and handle_session() takes
mdsc->mutex before s_mutex.  The window is the unlock/relock above it:
a session message for the same MDS passes its mdsc->mutex section while
check_new_map() has dropped mdsc->mutex, waits for s_mutex, and gets it
when check_new_map() releases s_mutex right before the wakeup.  Only
ceph_trim_caps() (RECALL_STATE), RENEWCAPS/FORCE_RO wakeups and debugfs
can race this way; CLOSE, forced umount and send_mds_reconnect() take
mdsc->mutex again before iterating.

Tested on testing (3f90412e989c), KASAN + lockdep, vstart, with msleep()
injection to open the window:

- one active MDS, failover + "cache drop": base leaves s_cap_iterator
  NULL after the trim runs inside the wakeup; patched serializes them.
- two active ranks, a dir with caps from both: base hits
  "kernel BUG at mds_client.c:2011!" (BUG_ON(cap->session != session))
  in wake_up_session_caps() <- check_new_map(), after trim_caps_cb()
  removed the cap the wakeup was on; patched is clean.  A single MDS
  cannot crash this way: trim only removes a cap directly when another
  MDS also issued caps on the inode.
- patched, no injection: fsstress + 10 failovers with cache drops, no
  lockdep/KASAN/hung-task reports.

Nit: "ceph: hold s_mutex ..." (lowercase).

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Fri, 4 Dec 2026 at 19:45, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
>
> ceph_iterate_session_caps() says that the caller must hold the session
> s_mutex. The iterator drops s_cap_lock around each callback and records
> the current cap in session->s_cap_iterator, a single slot.
> __ceph_remove_cap() leaves that cap on the list so that the iterator
> can finish removing it. This only works if one iteration runs at a
> time. Every other caller holds s_mutex: remove_session_caps(),
> ceph_trim_caps(), send_mds_reconnect(), handle_session() for
> RENEWCAPS and FORCE_RO, and the debugfs caps file.
>
> check_new_map() drops s_mutex right after ceph_kick_flushing_caps() and
> then calls wake_up_session_caps(s, RECONNECT). Session messages for the
> same MDS are handled on its connection under s_mutex and can run at the
> same time, for example CEPH_SESSION_RECALL_STATE, which trims caps with
> ceph_trim_caps(). The second iteration overwrites s_cap_iterator and
> clears it when it ends, so the cap that the first iteration is working
> on loses its protection. If that cap is removed and put in the meantime,
> the first iteration then follows the list pointers of a cap that was
> already put.
>
> Move the mutex_unlock() below wake_up_session_caps(). The session is
> locked before mdsc->mutex here, which is the usual order, and
> wake_up_session_cb() takes neither lock.
>
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers.
>
> Fixes: 0dc2570fab22 ("ceph: reset requested max_size after mds reconnect")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
>
> Notes:
>     This was found by a compiler-based check, part of research at UCSB SecLab.
>     The locking rule stated in the kernel-doc comment of the called function
>     was turned into a Clang context-analysis requirement (__must_hold) on that
>     function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
>     caller. An LLM was used only to turn the comment into a machine-readable
>     rule; the report itself comes from the compiler. The patch and changelog
>     were drafted with Claude Opus 5.5. I reviewed the patch and take
>     responsibility for it.
>
>     Testing: builds without new warnings with W=1 (x86_64, clang 23,
>     allmodconfig). Not runtime-tested, and I have not observed the race
>     myself.
>
>  fs/ceph/mds_client.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
> index 3791fc627714..61fc8bb826df 100644
> --- a/fs/ceph/mds_client.c
> +++ b/fs/ceph/mds_client.c
> @@ -6005,8 +6005,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
>                         mutex_lock(&mdsc->mutex);
>                         ceph_put_mds_session(s);
>                         ceph_kick_flushing_caps(mdsc, s);
> -                       mutex_unlock(&s->s_mutex);
>                         wake_up_session_caps(s, RECONNECT);
> +                       mutex_unlock(&s->s_mutex);
>                 }
>         }
>
> --
> 2.25.1
>
