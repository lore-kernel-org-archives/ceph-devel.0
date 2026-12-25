Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798172737;
	b=wsERASeO/NQpnqVklScwdaAfpCsQXEMwxNuJ+QLjXT94qshIWRoLGaX20J7uCtffH84V
	 G/YQIwunmdIOba3ffI02eHtWo49TSVnwYfZRA889jFsPU8yqnyBSA8vH2nvgMifNlFrgi
	 ANfuexRlcveujB4Ub5t1d92kIN6xqdaNw9tfBd3CzHmiN9yxPW1GiDwUa47VQVpZ7Sq9H
	 MD1V8SKZDBMn3n2CMhc+1CECVXD2TbgqxxwHwXnwHeujh5N2XFEnVJgKTjqwWKMQeuML1
	 UwmVV0wzOdXSu5/xRqWkeEHq2XVKcekQwkcIDkQdnwGvgSg3d6JQNNMEzGrGHGNvprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
	b=b7qbhvMojKfGZ+m1BQFSPaZ4DcJhKZGlb1YV6tpZ3ferAypSY+q4iJpmgINNApC5qtON
	 VIRg/MAGj2dSZh3OdfZMfUuR1rMOonKjXdprW9D3/Suu/8Nd+/e32EbDq8eR69unztvtl
	 4MZnh0Bk3XVxjXTaBwqwHo+D+nAEapxS3k4+BXXPk9rOQ4fv6cYziVmAS07jn15mNEUfL
	 QavrQIJ49ddjQ+GTFSlHoRHjBjYpwMNZ/J6OEsQitAT30mgdqC8ip/y9jj8jzEE4yg/2i
	 ux4N1j5/h+snjoVmpKQk1iArMuC2Uv3ui6RyobseL9A0lqdoGZy6iLZIlnqupmuznzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lU87mJMm;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ED0606A31F
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 04:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ED0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=lU87mJMm
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so23454755e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 20:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798172735; x=1798777535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
        b=lU87mJMmU1emUeIBAFVfKRbDLzEAm/hWif6Vpt3g+RDlnV7J3Ts8l2x4ZZQMLVJ4Hs
         AaA5LYxfUJUG0Baxd/V17/nxq3PB4NY13w0dUUIhyl5UYmeAm7Hc5gB9VriF9GicTTvu
         C8ufBDUcgIvZPXPod415UJ7gmC2TWTORYf7ajV2l/BTHyQjGD1TQDqloittHzdoN9J3s
         zOzPGyQOfk4Kcx++rcX62F1rkXUdKfzf8tcyeO8QlQf6RsYFsZqnNQ3+NgrMTTdOT2Ap
         yhEooN+mI3xbyR1PtkqqYo+oV1PiEZ0iBefD1hxsAmL8ca4hdzF1TeRuq7xIp/VbcCtk
         ypDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798172735; x=1798777535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oG3K8f5wbVsfrT4O8HHFpw94DsPFPN8wc0KQnvTNPM=;
        b=MKBriMTpaPCkgvT9JapOBuIFo/rbxpN3beJIRdIx8awDZ6YHL+N8V+CsIQk1/qAN0P
         PBH2H6sbrruCVW7fChMrj4tj5jAMGVvMjf5D4kU5a1h1iwfSJ3KNcXWKS3zQiWxsIfcb
         fWa9BSAIguENXt3HsAEHx9whkakw8LX/+39OZAhdCrxhQlrGALxpU67kLCwIgwQFowq+
         ln+xTax1aUf7s+r/rw2wwWYcQAIqdgwCCL+NV2e+i3RgT0v5hN0j82rh4C6QSXVYHmd3
         xjEN1+25mFOrR20m68CxCQJyXO4C+sYClJlYUWIO+TGbMA49+iVi91fL0VyXk1cC0wdd
         OzrQ==
X-Forwarded-Encrypted: i=1; AL+hErHc2bq2b/JgWaLwt9W/F5uCW5L0W39N2R48aaKEGllLt6OqsQd8jVweWn6dHbpGQss0rpQsWfOGypC3@vger.kernel.org
X-Gm-Message-State: AB4q+uFrioiJJuYh8mNgXAMrLsfIKki+H6ezze2UvhtPocthYnQ1KtK9
	bxqgxIBDJgnrNhgRgSQVZBkYYsFpqo/qbxAYIyOJ6nKRRpejyg+kRUuRcAxhBPmzuME=
X-Gm-Gg: AZFdTZdeS1epqRtxdipOtWGJN7zjlIuRJ5GyYhQgdxbxUVRD/RtMHSjdCubZ3WxtZ1h
	GFyVIGbFcgg2Jx/EK3jeA4a9YByoaKGug3YWrLtpogNGPcibDlyv51ICKz9aBpTXy9rLZjwyHNA
	o6bqw4Kwwt6PnisfsBr/7Gu4/KwCyEkF11+qWrCPM2dDmEBKCBX16UV3y9wox3J0VNLSQxXcmYS
	C94BUsaK8zgWk2zFhaw9ke0w5ft+pTCqXzJoexiD6J2uFLm5NS5Usz18EpEuXVNZWPk+IGeUgiq
	NctOExgsxkJEv3o8wsegXvYYDOdcsV6gfP9CCjRox9rS4TFl67dk+y1Be9vTCEvJecS6YFPIDfO
	mK+RagwDGCAXPNfWwvLiMCzzOqyw6YMEW2zzx6ZTOowO7Rxpvs018Pr3+y3me9tfAHy/fKVZY+M
	96lSQQNr1/quvguQeO1RWHe2v2D8sgE6K/KvURKawBdPGAF5jNIQ0pI8zZq+IAZZWYDz/RzKCT8
	UUHxNjO+zU5C2b0JHhxTLxvpIkGUc2LKYXWiKjprERdZrkLGRW5CgrODz8rJkrJKRs4LPVLHD+B
	T5izNgH2pj4eCDNVzWtCq5MuswFq6NOOVAdRDAWF+RtlGDAKCk+d9GCJGrl6Heq/H6INy+BYmsu
	U9m0Avc8EHNo2RD1cx/6etG1eiCdhXv/t
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr176241525e9.32.1798172734709;
        Thu, 24 Dec 2026 20:25:34 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm93407245ad.8.2026.12.24.20.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:25:33 -0800 (PST)
Message-ID: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
Date: Fri, 25 Dec 2026 05:25:09 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ceph: refresh stale truncate_seq during writeback
 after concurrent truncate
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798162363.6B2DC7B9.001.4jwSsP1wgTz3CNs@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the v2. It fixes the case in the changelog, but refreshing in
place causes two new data corruptions, one with snapshots and one with a
truncate from another client.

I tested on current testing (44e42d117715) with a KASAN + lockdep kernel
and two mounts, using a test hook that pauses a writeback pass between
two requests. With a pass paused, a shrinking truncate and an append, the
base lost 2018 of the appended pages; with v2 the file is right.

 > +	if (ceph_wbc->head_snapc &&
 > +	    unlikely(READ_ONCE(ci->i_truncate_seq) != 
ceph_wbc->truncate_seq)) {

1) head_snapc is only set when the pass starts. If a snapshot is taken
after that, the folios of this pass belong to the cap_snap, but
head_snapc is still true and pgsnapc still matches:

   write 4M, fsync, dirty the first page again
   writeback pass starts (snapc S, seq N)
   mkdir .snap/s1		cap_snap takes over S, with seq N
   truncate to 64K		i_truncate_seq = N+1
   pass goes on			refreshes to N+1/64K, writes with snapc S

The OSD sees the newer truncate_seq and truncates the object to 64K, and
as S is older than s1 it does not clone the object first. The snapshot
then loses the bytes from 64K to 4M, which were already fsynced. The base
sends seq N here and keeps them.

It does not need the hook. With 64M files, a snapshot and a truncate
during background writeback, synced data was missing from the snapshot
in 24 of 44 rounds with v2, and in 0 of 22 on the base.

 > +		spin_lock(&ci->i_ceph_lock);
 > +		ceph_wbc->truncate_seq = ci->i_truncate_seq;
 > +		ceph_wbc->truncate_size = ci->i_truncate_size;
 > +		if (!ceph_wbc->size_stable)
 > +			ceph_wbc->i_size = i_size_read(inode);
 > +		spin_unlock(&ci->i_ceph_lock);

2) When another client truncates, the MDS lets this client keep Fb, so
there can be dirty folios from before the truncate until
__ceph_do_pending_vmtruncate() has run. If the other client then makes
the file longer again, i_size covers them, and they are now written with
the new seq, so the OSD keeps them:

   client A                              client B
   12M dirty, writeback pass running
                                         truncate to 9M
                                         truncate to 12M
   pass goes on, truncate still pending

The range from 9M to 12M must read as zeros, but with v2 the old 3M came
back, and they are still there after fsync. The base sends the old seq
and the file is right. I needed the hook for this one. It happens both
with a WB_SYNC_NONE pass and with the pass in ceph_inode_work(), where
the truncate can only run after the writeback.

So while i_truncate_pending is set, the old seq is the right one for the
head. When the refresh is needed, I think it is better to pick the
context again with get_oldest_context(), as a new pass does. On top of
your v2:

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 4394875ee901..31001e0315cf 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -924,6 +924,7 @@ struct ceph_writeback_ctl
  	bool size_stable;

  	bool head_snapc;
+	bool stale;
  	struct ceph_snap_context *snapc;
  	struct ceph_snap_context *last_snapc;

@@ -1428,6 +1429,7 @@ void ceph_init_writeback_ctl(struct address_space 
*mapping,
  	ceph_wbc->locked_pages = 0;

  	ceph_wbc->done = false;
+	ceph_wbc->stale = false;
  	ceph_wbc->should_loop = false;
  	ceph_wbc->range_whole = false;

@@ -1553,15 +1555,24 @@ int ceph_check_folio_before_write(struct 
address_space *mapping,

  	if (ceph_wbc->head_snapc &&
  	    unlikely(READ_ONCE(ci->i_truncate_seq) != ceph_wbc->truncate_seq)) {
-		if (ceph_wbc->locked_pages)
-			return -EAGAIN;
+		bool stale;

+		/*
+		 * While the page cache truncate is pending, what is dirty is
+		 * from before the truncate and has to keep the old seq, unless
+		 * a snapshot took these folios over.
+		 */
  		spin_lock(&ci->i_ceph_lock);
-		ceph_wbc->truncate_seq = ci->i_truncate_seq;
-		ceph_wbc->truncate_size = ci->i_truncate_size;
-		if (!ceph_wbc->size_stable)
-			ceph_wbc->i_size = i_size_read(inode);
+		stale = !ci->i_truncate_pending ||
+			ceph_wbc->snapc != ci->i_head_snapc;
  		spin_unlock(&ci->i_ceph_lock);
+		if (stale) {
+			if (!ceph_wbc->locked_pages) {
+				ceph_wbc->index = folio->index;
+				ceph_wbc->stale = true;
+			}
+			return -EAGAIN;
+		}
  	}

  	if (folio_pos(folio) >= ceph_wbc->i_size) {
@@ -2198,6 +2209,13 @@ static int ceph_writepages_start(struct 
address_space *mapping,
  		ceph_process_folio_batch(mapping, wbc, &ceph_wbc);
  		ceph_shift_unused_folios_left(&ceph_wbc.fbatch);

+		if (ceph_wbc.stale) {
+			/* pick the context again, as a new pass would */
+			ceph_wbc.stale = false;
+			folio_batch_release(&ceph_wbc.fbatch);
+			goto retry;
+		}
+
  		/* did we get anything? */
  		if (!ceph_wbc.locked_pages)
  			goto release_folios;

This passes all of the tests above, including the case in the changelog,
and the snapshot test without the hook (0 of 22 rounds). No pass hangs or
spins when the truncate is held for 5s.

It also fixes another loss that the base and v2 both have: with 12M
written, a pass running, then a snapshot and a truncate to 2M, the dirty
folios beyond 2M are dropped, and the last 8M of the file are missing
from the snapshot. Please mention that in the changelog.

The patch has no Fixes tag. I think it should be

Fixes: fc2744aa12da ("ceph: fix race between page writeback and truncate")

Thanks,
Xiubo
