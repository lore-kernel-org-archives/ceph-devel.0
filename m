Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723376;
	b=I9CbsSKlwCagTZ4PCmFktQQZkkRZ/4HPDLbQSZ6rIYXdoiIne8mSjcUP2+zh8P8ZuZ9X
	 w0SLE2chnkCn4KFDyr5duqtWiJ6n8PAuP7kbWijkPhLwuwOTcJWuysNEHL2BBmBUSdt0y
	 PbA3/jwvJVh31EUTYSrRIeAiO3mecsZW3ejdzG480I1QjpVT0AtgeVbMtLrF/VYcGUXC1
	 GdndM2FxrtLGH3j5iLcnXQHevYXg4yfqhrte9qLo+FVw7oAgLCsbeRNBFoRSYlu1htnPv
	 dRJ/iyQmHZAf0LftRsF9Cg7jYhQsdv1dODqZSVll0WefuvlKqJZ49RvA9ZacSrgr6GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7+5UEiBQsCaziS0P4BeXk0ogYc15V2nYwYK30XbVoUw=;
	b=5exkkJjviqRkhOOOnm9UfFx8H/JprZjx47hixPctSceRz8mGy5TzO4yeEgpOJmIQ94V7
	 7pYGLcEPOZ/Yrbl92TTL5KiCN0rZs9ERK7q+5PbEAJNoFZAe4HTelQpAqswBuHwguGA6U
	 QgPKDx5S+ZrY2JZ7Xcwye2oUa+M9oytsLzgGn0dmAZnIWombI+jZ5etGMNNMFzrNf6Pcy
	 Et2cG3uKMdRIsDu7Xo7ddNY+uM8WIoUzbvcN5FAU8pvlXyDcbvk6exIWq5LJD7GMvmf52
	 FZv5nJ55w4bqctRf7mVBYhCaFI8HysXKOLvzEmgKdOxgAQF+M6pVHqHQX3VdJzW3MCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m1I98kK3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F045606A31D
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F045606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m1I98kK3
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso689712966b.1
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 01:49:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723374; cv=none;
        d=google.com; s=arc-20260327;
        b=jCUdjMd6LI8+ERBemoAsbU/2dTQCLAcp8hn+9ykfYdr15VNW91gSzFZmEM7n3v9IaW
         lz3Z46onqzCiSXVG7PBVzPt+aC7aPDlkDQhmhzE6fETr/6z2zbRfXL00WjSNB19NTSS4
         23yo80pYBfPAwINPicA4p9ogSlGHM4o/vx4Lz7uBpHmfctZFkxm9sX6tUSLwimxtW1C9
         29AMi6QvGuVsHSGr6PQ4Sg6Ekud1iU66PNwHquOCI1K+kO90uOhS5PZ9Y3sq1TAbUalw
         oCEj3aXYxrlBbE3jT36MUvWzOZi+kWDLxlCpFedzs+sKTzPBxrYlJLC/X8/UswoXgD/L
         RwQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7+5UEiBQsCaziS0P4BeXk0ogYc15V2nYwYK30XbVoUw=;
        fh=kDHr6zdWjInuGhNbopIvJLc9OzWmrWc0MCMBAEa8enk=;
        b=mKV9NfEF6bSu5dlfqZTC+MN0IKU5WXt2iTxvKU9x7HOr6sJ4U/OUCQFCaFnHJTcfPo
         fmvAyHmkBxtXEAc2Ew7Ftwhb7AIw702wt62Ots8gkjqhvLUTkr6YiBR+DZWVzuVL9AGi
         JdP8LNwUZ4UJ/SNQt9YO38PaeURxscrkw5pC3assXNvWWj5xyw9eBPyGdD4Z9bJOIb6/
         Wtdxkj5yU7T5gvxmIfk0qS6E1zJ7N9OYMc/xIAlUZz+c9xfwgAjJUIsJ2TC0E23EXw66
         DMso3dj7wzcEoWoNCMDNLrxdTfRjjHe73IkQAyXa87XzlqM3M1HM3JCRR6lDAvjW3UIJ
         RQ0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796723374; x=1797328174; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+5UEiBQsCaziS0P4BeXk0ogYc15V2nYwYK30XbVoUw=;
        b=m1I98kK3JfeWpPBrQ9QlqvJuzB3MmEyfSxd0HQiXzqdrRYqxk0hdLjAihqkJccX9ZL
         gMcRDfi+hrqd49drNnme0Tf29qIfkXTVe3q+aa1m/z9SjTuriHFHK7jUJIzsPXRqlwa7
         8Kn3zBbIHulj6r1hbPOhF8tfcUE0EygI/0XNmKmqe5hLnyg1gHnkUC41NhOZV5hQrSi2
         TfeDneCIB2tZsQ5LISgQ/vQgWRJNPWNs9lGdh3auuuSm/NbnTr2ivUZtuxiCRbFP++KK
         hY+Sp+wza1k5IC8FQpMI9On4yWe8JvWPtOrUtroaHwJ1OZeeN3iIeKQ6oxIq6R8g3G37
         eo+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723374; x=1797328174;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7+5UEiBQsCaziS0P4BeXk0ogYc15V2nYwYK30XbVoUw=;
        b=X1ea6/pIRWPecaou4MmrhhWpLfehHpu7qyhnOmipFByfSmqX3zwFr0YBg2Rj2NnBjX
         wmPPdymnEwOy5gevOm11qtKuJ4lCYJ1Uv8fZhkphmFk/dQO3m4NQWQEGTOD2V16Nc6ND
         hQdGeoq5TaDLDyaef+BnmttfNByiaASBvxqN+cA08rOZNwEg1ilLWZpnTg23qUThVugg
         gU3SmL5i6bTEECUUsazmNp3w1TvmJfqdkH/SC5IDoIpl0+IZjGW3fWgEjoAyiyczEdrI
         3Kc3mXlzQisbt3+yaEjNXEmwpHwN5xdLc/DqVxw+kkiEFChwr7luWL8DWBpntEPNQE8R
         BLTg==
X-Forwarded-Encrypted: i=1; AL+hErGe37EQjJF7BJfIoR2aUmc14w80MC/JjErrtPq9+ftx91M0yXX4xaXZo9fvfyxDfU0vbWltLC/tPFSt@vger.kernel.org
X-Gm-Message-State: APuU4Z/S7oUBQbrx0vkzjLvNgLufUwP4B6/b91oQbj81Ja0u/WVizcsJ
	78s5eRqTwPS8FoWtOioJyTlb5UgFrlsJSqA766h64HqgAGBvYxOQlFew2Yu7j1FZPuHq7UwHY+3
	m7yxD09bB1QfL7kYmP7q9LORfI4vZX9FkYM8hnSAkDatoWch0pRaGScAvbA==
X-Gm-Gg: AZFdTZfWwnyhh0BM1NCQrsisKuKbUqKNjf2lMOPDx0MB4Kip2m+Nke7cxcVHyczj8OO
	PI7amVXf2XlWE1wFkrRJLeQAe21mVMjparQOfeMlW+6iFgEK4PdPdPtuo3XwSuY3mmXKBLEevbf
	+Os7UPujjrp+dnVbrjP3iZ7gioWH+dDQJciqmcDAG1AiNopB7ZTF8FjQOQ481PmekrYkjfeUVwc
	KNqMcNqHxYc53aRzq+JuGZ9HI6bgaFEIvzISJWqrmoq9DTyXctYjszlOox0b44kFk7IERdcn6up
	RZsotMGbf9r4y5XZO8N7ZnsIsHMVOopV/gkT+YMYwwcuY+Jk5iOAr/GBrMcTcEaoYbC6y8nvwT3
	keF86xk4yYjDb+4sY+NKyE2pmd48mPbbaoggobEUKADSIFTLUX0JGrfr/42q9+MKPLye6eoYmap
	JLXWGsLZ4CfNGd7f8CQVDi8Ap9v7SvhLaLcIQu5f6vm5rgkCnb
X-Received: by 2002:a17:907:ea5:b0:c52:611e:96cd with SMTP id
 a640c23a62f3a-c5262566997mr903172366b.23.1796723374404; Tue, 08 Dec 2026
 01:49:34 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206205549.1573571-1-zong.carry@gmail.com>
 <20261206205549.1573571-2-zong.carry@gmail.com> <CAOJNxRKCrSLCRn4wD8ZPuncLxZT=vr_hKMojCbZR=251O4Yo_A@mail.gmail.com>
In-Reply-To: <CAOJNxRKCrSLCRn4wD8ZPuncLxZT=vr_hKMojCbZR=251O4Yo_A@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 10:49:23 +0100
X-Gm-Features: Aa3M54qh3xUvEYyJMAAgiRhaEDDJGLrSbHL2zguTFgpgcIW8PVJZZENZ_bU-PXQ
Message-ID: <CAOJNxRLenuYPxsebCe4pfyYpQ+56JO5WiZbkJg9dLCh-ff7OOQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] ceph: reject mismatched parent dir and unlock new
 reply dir inodes
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
> done:
> +     if (unlikely(err < 0 && req->r_target_inode &&
> +                  (inode_state_read_once(req->r_target_inode) & I_NEW))) {
> +             iget_failed(req->r_target_inode);
> +             req->r_target_inode = NULL;
> +     }
>       /* Drop extra ref from ceph_get_reply_dir() if it returned a new inode */
> -     if (unlikely(!IS_ERR_OR_NULL(parent_dir) && parent_dir != req->r_parent))
> -             iput(parent_dir);
> +     if (!IS_ERR_OR_NULL(parent_dir) &&
> +         unlikely(parent_dir != req->r_parent)) {
> +             if (inode_state_read_once(parent_dir) & I_NEW)
> +                     iget_failed(parent_dir);
> +             else
> +                     iput(parent_dir);
> +     }

The other I_NEW error paths nearby use discard_new_inode(): the target
fill failure a few lines up in ceph_fill_trace(), and
ceph_readdir_prepopulate(). iget_failed() is the better choice here,
because make_bad_inode() unhashes the inode and the bogus vino from the
MDS does not stay cached. Please add a short note in the changelog, so
readers do not wonder why the two helpers differ. The same applies to the
hunk in handle_reply():

> +     if (unlikely(err && req->r_target_inode &&
> +                  (inode_state_read_once(req->r_target_inode) & I_NEW))) {
> +             iget_failed(req->r_target_inode);
> +             req->r_target_inode = NULL;
> +     }

Thanks,
Xiubo

On Tue, 8 Dec 2026 at 10:48, Xiubo Li <xiubo.li@clyso.com> wrote:
>
> > @@ -1683,6 +1683,28 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
> > +                     if (unlikely(req->r_parent &&
> > +                                  test_bit(CEPH_MDS_R_PARENT_LOCKED,
> > +                                           &req->r_req_flags) &&
> > +                                  !test_bit(CEPH_MDS_R_ABORTED,
> > +                                            &req->r_req_flags) &&
> > +                                  !ceph_vino_matches_parent(req->r_parent,
> > +                                                            dvino))) {
> > +                             err = -EIO;
> > +                             goto done;
> > +                     }
> [...]
> > -             BUG_ON(ceph_ino(dir) != dvino.ino);
> > -             BUG_ON(ceph_snap(dir) != dvino.snap);
> > +             if (unlikely(ceph_ino(dir) != dvino.ino ||
> > +                          ceph_snap(dir) != dvino.snap)) {
> > +                     err = -EIO;
> > +                     goto done;
> > +             }
>
> With the early check above, this second check can no longer be reached.
> The "lookup link rename" block is also only entered with PARENT_LOCKED
> set and ABORTED clear, dir there is req->r_parent, and diri.in is always
> set when is_dentry is. Keeping it as defence in depth is fine, but please
> say so in the changelog. Otherwise it reads as a separate reachable
> BUG_ON fix.
>
> Related, in ceph_get_reply_dir() (not changed by this patch):
>
>         WARN_ONCE(1, "ceph: reply dir mismatch (parent valid %llx.%llx
> reply %llx.%llx)\n",
>                   ceph_ino(parent), ceph_snap(parent), vino.ino, vino.snap);
>
> A malicious MDS can still reach this on requests without PARENT_LOCKED,
> e.g. the LOOKUP sent by ceph_d_revalidate(). With the series applied I
> still get this WARNING when I rewrite the diri ino in such a reply, so
> with panic_on_warn it is still a crash. It comes from bec324f33d1e, not
> from this series. Since the series is about hostile MDS replies, it may
> be worth turning it into a ratelimited pr_warn_client(), here or in a
> follow-up.
