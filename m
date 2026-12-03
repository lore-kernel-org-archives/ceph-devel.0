Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281726;
	b=QRxBFZqlYMQSsx4P07Tx2SQ2RvUvbpCjwT5xox7Y8MWO1p+15TsXRj192fnqxjoOhsO5
	 3jWgkXKU4Y6oODe0OhekVaSxd+C12d5PkVmX/fQwQbYuehFgtTAcF94zz2PCOlYOhr5Zm
	 w04iygE+Dli6zz2vgPxULcXnFoXQt5KykpWXfAVZSKuaFnzF/lBC4iCDJe0g0FFys8+EX
	 pX2Y4Bln0YT82xmTp6dyYnPGo9WV5rmjN6xnLaHmJS8qjrs/jw2gdY78L7QqzjNQ5A5A0
	 s00EqliMJVXk2HkMxweEQEUwkLg2L7qCRpFWQIW5fpkAkPLr9Z58ZUUmqvsLqo9LSMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
	b=SONEslKxdx0S8ysB2BZv8gR8+UDk1CoWqI8WDxMhxMyXd4CEZwoqvPnObiUjiRm7IBf/
	 vqu8AmfZlt+VJp1mD+tIbGpBTgAglS2J2PVVgKCSzDHVm8zZJ2BNLGcu7jWMP/X5IgcMx
	 zh9XZBSCkay7xZWd/+QFLoH1zqERtPnu9/AtdAkM2B2mqJQwJBuLh2bkQ1nnkNg7K/fm/
	 2OXQH/GwiCrca+bxsSRzFjmhPci1VM7Mwgj9/x34aN9UE5ipQJkdS8H4b+5g0ftH+8C6h
	 bdpJIJp2WTEEmnFxlYToNkFuHoDApW1pPKHFlwGQHkcL7f4Kl+JkMB88MxHEbtohw3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="DIOUKY/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FCF606A32D
	for <ceph-devel@vger.kernel.org>; Thu,  3 Dec 2026 07:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FCF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=DIOUKY/w
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4395d31228so2458865066b.1
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 23:08:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796281719; cv=none;
        d=google.com; s=arc-20260327;
        b=QxrEXwEImPxmVcIHljYUXhSP7XXLrk7Knx37HhQxmmsx8TqcGfSlpNA8uaSKYLb3pp
         VhpLH1qxHqtO2D9n+t7dtMbD4GtX1y/1LYRJoFbDekPLIIMXomunY79GnrGipJmP8DWF
         gXysNask0peUZTcj5GgkllYJVjUWjdhI+99ap+e77vTXOHXg3PfAHivZS47vvIlmAqSC
         iKmXy8U9pX/ckXeRFkJz+1Lr2gaBsrEzZZkvraSF19H6YB48u7ps9tbwWmWJUEEWz3X0
         vGwfkzLTy6zvcoSmlY6v8+FsXeoZzP2khHy/1L4FWV0OLMS4ZOMO9pjmhqtuQ5QI5Iwn
         KzFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        fh=agRVVTO75pnfEQIMr2hCOaLT9bQtEtZkjyIQBV+lFsY=;
        b=CmYZl/sYShLcQI7ovfVEcVhJBStgjiOGwRdUPHnAzFxPDWbOre1pn3qtSXj0UAAMxt
         6S4JPIfI8u8mpZ5c/um+i7M22kTYTnOfpvTp65m7enSv3pkvbouO63Aak8EHtm0GxbQT
         MLIC3Y+6hUnGoavj1QyK97tPOnqQhGhaAxAJf5KJoiOJJsbSTSqyZLvECAjvCNJ2RoAw
         CPwBbVd4eQEYuMi+MEAiq7WvOw6vLT0ih4nJQ9u/ZyMfrdylSDRSqBOlxuEO44oEr82X
         ++C1O6D8ZNQbQfq1QwjiLtR3vYmp0x9jX4LBVDlwbTikyVdllows4nsqIO5HBGVgrvDU
         7isA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796281719; x=1796886519; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        b=DIOUKY/wPjTpzn27+XZICEiVuAFAbVHrXMGg7dpiLtEr69teljxbFNjDrUOuk2Unnn
         6V0VYj8IJCGbH1QKsj512yvAf2iqoRG47A6sGwJ/GbNnWhJy1HLnylk3sCM0bBtvgbrg
         kyIFwLdXO6Gzh8y36OWT7aK5Sh65fEzAnNn1JT/VQR6RM4D5KoDhtHeSYvE7rm5j95Cb
         QykG43YPW9PwTXaKDJ6hGOWS4eh6K1TVh5MHme4v07ZkRHelpM5eeCHSlvjeGUVZiVuX
         LmDsJWkvp42yek5v1mwILFDwmyGwr8R8n0lv2qgkluCe96sFn41aNmgT6YgFCgEoPhVq
         3sNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281719; x=1796886519;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7hnFQUKuketrGZpjb/vWbgKzuHaZzvR6FqFcEDiGAmI=;
        b=rIV8aCMpNW3OAteyifcRCymeBhLa6OVGcYh8ZqVkvakokBVXg2heMZ5/iRJVLY8V38
         Bp9XUczOwgH7z6VoUvfL6BDduhor53wDOkeRlti8o3FAkxKWKwpiOU483/qK1VpGvti0
         bkWzR4xnGG3UirqWbpzLPqI0okDMolhSYFW5tgV8K+029ZZeKPVBGF59nRCYNbzYjDgu
         Axb++YLhsUdW+Z0kVQLzym9lxEWyhldSJ9IWTqqenjOrW8zI7YbpiNdDW7koFGV65swW
         kPXD8nyT6LqqAjt5ACu0FjH6fwHugrnX6fnVGg1chm29ZZkXvAxh6NcX1xBSqfg7sw3x
         dDFw==
X-Forwarded-Encrypted: i=1; AL+hErEPID1CxDsBH2lewTnJaB8ykBRgyUoYw+kPReuR+kj51pxkzsByzUOrzjEzeYF4gqA5wz/Uf2bGE3Z2@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZyyUcHyyeBMsCZTsl6iYTElJ3eiArdus/5ihwjjp48qil8g9j
	sZu38QnFd3xgSH5mVtSVTBM3VO++qWtvi7SdBt2WrW37/k9/swt+KFvmf5DBIDzvCCJMgucpMq5
	JMRrbwB1YN7v8iOOKnZEXr30+HMXNC3eIo9JwGdH83Q==
X-Gm-Gg: AZFdTZdCB+O3q2jDkYmTf7r4l4Hj0+fFeps5Y7IdhDNoncutdvZRBRGk+myUFU1wpWe
	FJxcNqaSgQA83ZLMDYwN43QLPrzdrX/vjLYKR2c8yPSu13T2nERt/UPq+j/lMKoMxu08hT0aDel
	CjoN3+madppaMIOIu/V96aJacnGs0Y2qm0BkM/Rv7IoL2ScDUXYdLVWfsOwoYnjAAYrQGhvmi42
	T3ns8xAOPxojWdqON8WtIPZ8gs3WFaYtRa6k9Nw+tsJiKdxTMuahVb7aI3jhGiBZ2AXf1PGMK3X
	mmbcpuiYIKB8dSLBqpr2vDI/0IVkixfyP0Lcb5dQcWDkGAJuv20IwFJqWin+MbBvZxwW4o6iM4H
	WwHHPwIMFHveul/ZI923z8wdRSXKRoBiHq/uwdFZgUcr8aaFxBL1C5k3HPVBaELd+l8qa025qNK
	1kJ6WunIkZ51raAOcyewV4IZ0MwE4=
X-Received: by 2002:a17:906:eec2:b0:c52:655:7102 with SMTP id
 a640c23a62f3a-c520655732cmr1269921566b.39.1796281719170; Wed, 02 Dec 2026
 23:08:39 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
 <20261202120022.538690-1-amarkuze@redhat.com>
In-Reply-To: <20261202120022.538690-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 08:08:28 +0100
X-Gm-Features: Aa3M54pYmSmdlVxmAZB_W1Wuvwz689wu-BmEGIIbaN4zDGGH5zfVHGu0kn4Uvts
Message-ID: <CAOJNxRLYtik3sBZNefmvC=s-VScfhDkYcWqTV=6pvmfQvi8-Wg@mail.gmail.com>
Subject: Re: [PATCH] ceph: only check the caps of a clean file early after its
 last close
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the review.

On Wed, Dec 02, 2026 at 12:00:22PM +0000, Alex Markuze wrote:
> If data writeback finishes shortly after the last close, the completion
> check can run while the recently used write caps are still wanted. The
> new guard has already skipped the idle check. A second client opening
> before the wanted interval expires can leave the MDS in MIX beyond the
> time the old idle check would have run.

You are right, I could reproduce it on a vstart cluster: write 4 KiB,
close, then sync() at once.  Without this patch the client gives Fw
back about 10s after the close, with it only after 65s, when
caps_wanted_delay_max is up.  A second client opening the file in that
window makes the MDS revoke them, and the new client has only Frw for
20-30ms, until the first one has given them up.

v2 will queue the file at its last close again, dirty or not, and skip
it in check_delayed_caps_list() only if it is still under writeback by
then.  A file whose writeback completed in the meantime gets the idle
check as before (Fw given back 6-10s after the close in the same test),
and one still under writeback is left to the check at writeback
completion, which flushes and gives the caps back in one message.  The
caps messages and journal events per file stay where this version has
them.

> In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
> Fb. A third client can then complete a write to a different part of the
> same folio, and the mapped client's later whole-folio writeback can
> overwrite that write. This is possible without this patch too; skipping
> the idle check can extend the window.

Confirmed as well, and on the base too: client B maps the file and
stores to bytes 0-15, client C does a pwrite() to bytes 2048-2063 and
fsync(), then B's writeback of the whole folio overwrites C's bytes,
5 out of 5 runs.  The same test with pwrite() on B instead of the store
loses nothing.  With v2 the patch no longer extends the window.

I also tried to fix it, two ways:

- Have the mapped client wait for Fb in ceph_page_mkwrite() when it has
  no lazy I/O, and drop pages it cached without Fc once Fc comes back.
  That closes the window, but a store through the mapping then blocks
  for as long as any other client has the file open, even read-only,
  and two clients storing to a shared mapping of the same file wait for
  each other until one of them is killed.

- Keep a copy of the folio at ceph_page_mkwrite() and write back only
  the bytes that differ from it.  That misses a store of a value the
  stale copy already holds, after another client changed that byte:
  the other client's byte wins.

Neither is good enough yet.  Since this is not caused by this patch,
let's discuss and fix it separately.

> The CephFS POSIX documentation describes a cache-coherency limitation
> when a file is mapped on multiple hosts. Does that limitation also cover
> this case, with one mapped host and a separate ordinary writer whose
> completed, disjoint write can later be overwritten?

Not as it is written, I think.  It says the mapping host's cached page
is not invalidated when another host writes, which reads as "the mapped
host may see stale data".  Here the stale page is written back, so the
other client's completed write is lost, and the writer does not need to
map the file at all.  It has the same cause, but the effect is worse
than what the text describes.  At the least the documentation should
say so; I can send a patch for posix.rst if we agree that is the
behaviour we keep for now.

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 13:00, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> If data writeback finishes shortly after the last close, the completion
> check can run while the recently used write caps are still wanted. The
> new guard has already skipped the idle check. A second client opening
> before the wanted interval expires can leave the MDS in MIX beyond the
> time the old idle check would have run.
>
> In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
> Fb. A third client can then complete a write to a different part of the
> same folio, and the mapped client's later whole-folio writeback can
> overwrite that write. This is possible without this patch too; skipping
> the idle check can extend the window.
>
> The CephFS POSIX documentation describes a cache-coherency limitation
> when a file is mapped on multiple hosts. Does that limitation also cover
> this case, with one mapped host and a separate ordinary writer whose
> completed, disjoint write can later be overwritten?
>
> Thanks,
> Alex
