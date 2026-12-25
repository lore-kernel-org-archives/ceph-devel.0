Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173260;
	b=uxMp8xIDraTJL8ucDV8FOrjxY4ShgX0laSnrqYbUh5X5h4W9u+h5guI2lqedzYo3dhqY
	 Ff+zkCm63uSzPYGATZo15Ct7e53PLKZeLb0uHMDnbRLHzxPBOxrF7r4A6tJhNkG5qZAkF
	 BUM+N1si/4PIY7kWLrSRwCkZaJGe7pVVgrX7qKZzearXdpmh7nmvWPiuY/Sd2GoMIT91k
	 2Ub+qpyhELXJZfII3Hv95dDU0zlZz6zFnhytuW3jzeznyYPw43v5uOHOuVmYN0o7ppOBQ
	 qjRKrQpFK3uaaX3jVsAzdFNe2qpWYsKpzvCdMPikqYhSJkeGyuQNB+eMtU2KXJCFciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
	b=xhM3xi9/nkbtNELcaAKgwd19nNCc1O5dU0q39zwfP+9x9FG+UtyTpYvNwgLh1uAq2dKU
	 BpBBi1wgOec5ZW0hyc6t2S80Y5i59JktVZGCxssqy3RHOzeJ0LvkvkwrugUnr52IMeEnt
	 FBKILugCwAIksFJOyjqMaW6FdsQ6iPvdRpM/q1OEKlntxT7JQ30g8eruiRW1rV9lQwHuW
	 6dBUNDn5bmbsZWnPiXfIJNDOsrLz/v2nnIolel8CYhreRebCxvYVXDYhqIjxZBT9dvm49
	 ZWE/TMwxhYoQPqTaHLuz/eXliHRTmtJtgnsExKKI7xbqtY2f25CuPWAOQHkyPc5pUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CUsOYFNR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DCC606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 04:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CUsOYFNR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23742865e9.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 20:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798173258; x=1798778058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
        b=CUsOYFNRu71xb2dW/vewbE0qUksv+26pdL9iWUcCxJnTm/1ufd1k7k2QVJgqNHJDSo
         358J7CXkX55RGCs6Yw/wXwczqsF8VPcufiIoNdfZx7N4AUbrhrUz1smWm6xlQvi2fWWO
         iNSdhOAy5AA6kIB9Q0rdTHfKzxZEWZUykPtnJVtQyTcqGJ8UOG2xhoDMiaPtPeB2rdJ8
         fqZnKwdpYVU+L7Ltz+qdEy1owmODZ7sJ+Q940XfTIIK95H6Kl7tr+K7yD2vDDrze1WIl
         qcLScOpgbZUVuZfKndQ/HBYEK6E++o+vodssxuSDd4VdTs393EMnAJXkobxUmHXIOaP+
         kp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173258; x=1798778058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
        b=v5hGiEgVheBNHY8dwfV7lDznvoytBSxu6/ChoEYcfvdsUmsmByRsVT+4nyMpIwNOYS
         4pPdAFmkjQPOEXXp9kr0dQXW/QeY+34tWZu9riaRY3/3S29y58NAycxPbbl658uw9Szz
         lpYsIGTBNNZkHWSmczD5egS1XOi0jP9QxgD1EDJanWg4Sqgr09a3j34KNQz91MU8nTHu
         PgwIbA8rGz35IQ3eqbL80rcWYZNUmAQCd5I1X+c7pkYuFNJyjS/h665fDWl/mHHGa7v3
         Dwtz/VNMJeu/U/3VQBWNSy+Lc7h/lOlYrEg2wBXVWNSfuc7s4T1ojvkqMpYNogDdCMG/
         X1Zw==
X-Forwarded-Encrypted: i=1; AL+hErH0GeYAhevnR2yIfEvn3EGi4N+Q9lhJ8iEN6XHa1+BlgWeXse5GcfZLKoG6u0y9XErjqhtqA7QzpHcC@vger.kernel.org
X-Gm-Message-State: AB4q+uFRvxMIhosqn4pfrsLDZxGk6KTuY5ieTBPWy20ep1kZ+qturG9V
	BUL9TcGH++b4s4oiFc8y6OgxO7kKYGM8GRPHOCVitX0vzC55StL+yf4q0yVr2w/6fyI=
X-Gm-Gg: AZFdTZedNDes7ejcek85Ue+8PJW2FTNaroF2VxFIqR+kY+5FgxOKaarsySLQGrXpUOj
	qKYqF104E4rnftIgyOdlrGCWj8A2iVw9+MQ9fkqdBb+O7U/EHVAW+ulSDPsBuc4lLmmRiTjCUHk
	YYsnNhQTrVvo94VgB7/wG9pxtjOBwcLQrRorZjHms5ffP3OAP19RjQKNpwjGpAdGXyzZKmB0GHK
	pgJzDmOl8EWqrNFasA02X3p2F1IuNTy/lS13L64K/mqBFPoj39DjPpMitRUyEvNqVJUxgRyLL8s
	oKfAkxH3MODMSALzMeXns2dlWHHiTMget5P0VYkK8seRYBGlyhFgG/Rnzos3dtBX43Mktc+so85
	x2vjqTyyGSc3dHDYBVpbjZzVSZk9xzkrrz+ttragZbwLWP20hZYnS9qaT6tOPvMFZuUqAWbqs56
	mnM1VlbkBxsy0Bbtt/McRKY/BF5RyV3KJauJ83tyLOhjTOmxotI5Kwgo6LAVYfl2Zat65KE4n6J
	BRgANhTd/iu096G42HYfebQTNADPYzr6Bmc6ACPGDx6tX5/SfOllZpZfd/FvUtb1PXqGoUx9Za9
	N9ODVIUzdQtY5xw9KyTqKnxP8AY40vAoHAR+dMmVo8UJVsbDnaTdOF782TBL2njbqyLProIX1/O
	qEDQQhQheM4WdJIMO1X56CoJhuD3hkLKg
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr150358435e9.14.1798173258038;
        Thu, 24 Dec 2026 20:34:18 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm24186946a91.5.2026.12.24.20.34.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:34:17 -0800 (PST)
Message-ID: <217f2083-5c7c-4f37-be70-6f1953faa7a6@clyso.com>
Date: Fri, 25 Dec 2026 05:31:20 +0100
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
Subject: Re: [PATCH v3] ceph: fix deadlock bugs by making iput() calls
 asynchronous
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Mateusz Guzik <mjguzik@gmail.com>, stable@vger.kernel.org
References: <20261221115027.700069-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221115027.700069-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v3 on top of ceph-client testing (52117d176e39) with KASAN and
lockdep enabled, on vstart clusters.  Test-only hooks widened the race
windows and reported every eviction that ran in the messenger or
writeback workers.

The patch fixes the first deadlock from the changelog: on the base
kernel I get the same stack (inode_wait_for_writeback() below
ceph_put_wrbuffer_cap_refs()) and later sync calls hang; with v3 the
inode is evicted by a worker and everything goes on.  A last reference
dropped in finish_netfs_read() is also evicted by a worker now, no
longer by the messenger.  (I did not reproduce the second deadlock
itself on the base kernel.)

I found two problems that need a change, and some evictions that still
run in the messenger.

 > @@ -1693,6 +1697,8 @@ static void ceph_kill_sb(struct super_block *s)
 >  	}
 >
 >  	mdsc->stopping = CEPH_MDSC_STOPPING_FLUSHED;
 > +	/* drain inode references from last message/IO handlers */
 > +	flush_fs_workqueues(fsc);
 >  	kill_anon_super(s);

1) ceph_kill_sb(): this flush is too early for mdsc->delayed_work.

delayed_work() is still active here; it is only cancelled in
ceph_mdsc_close_sessions(), called from ceph_put_super().  If
check_delayed_caps_list() holds an inode while evict_inodes() runs and
then drops the last reference, that reference now goes to iput_list, and
nobody flushes the list before generic_shutdown_super() checks for busy
inodes:

   VFS: Busy inodes after unmount of ceph (ceph)
   kernel BUG at fs/super.c:731!

(the BUG is due to CONFIG_BUG_ON_DATA_CORRUPTION=y).

With a test delay of 4 s between igrab() and the put in
check_delayed_caps_list(), the first umount crashed in all 3 runs with
v3.  The base kernel passed 6 of 6 umounts with the same delay, because
iput() evicts the inode before cancel_delayed_work_sync() returns.  So
this is a regression, although the window is small without the delay.

Flushing once more in ceph_put_super() fixes it here (3 of 3 umounts):

	ceph_mdsc_close_sessions(fsc->mdsc);
+	/* the delayed work may have deferred a last reference */
+	ceph_flush_inode_workqueue(fsc);

 > @@ -2052,7 +2052,7 @@ static int remove_session_caps_cb(struct inode 
*inode, int mds, void *arg)
 >  	if (invalidate)
 >  		ceph_queue_invalidate(inode);
 >  	while (iputs--)
 > -		iput(inode);
 > +		ceph_iput_async(inode);
 >  	return 0;
 >  }

2) remove_session_caps_cb(): "iputs" can be one too many.  That bug is
not from your patch, but the patch makes it fatal.

ceph_purge_inode_cap() counts a reference for dirty/flushing caps
whenever i_flushing_item is on a list.  __ceph_flush_snaps() also puts
the inode on that list for a cap snap flush alone, and then no such
reference exists.  If the session is removed in that state, one put too
many is done.

On the base kernel I saw no visible effect in this test.  With v3, both
this put and the one in ceph_iterate_session_caps() can see i_count == 1,
so the same i_iput_node is added to iput_list twice.  If ceph_iput_work()
has not run in between, the node points to itself and the work never
ends:

   BUG: KASAN: slab-use-after-free in ceph_iput_async+0x9e/0x790 [ceph]

ceph_iput_work() then loops with a failing queue_work() (about 2.4
million times per second), i_count goes far below zero, and the mount and
umount hang.  I first hit such an endless loop in a umount/evict loop
that did not target this bug (recover_session=clean, client evicted by
the MDS).  I then reproduced it by dropping a FLUSHSNAP_ACK, evicting
the client and starting ceph_iput_work() 50 ms late.

Counting the reference only if there are dirty or flushing caps fixes
it; with that, the same test passes:

+		/* held while dirty or flushing caps: __ceph_mark_dirty_caps() */
+		put_dirty_ref = ci->i_dirty_caps || ci->i_flushing_caps;
  ...
-	if (dirty_dropped)
+	if (put_dirty_ref)
  		++iputs;

This should be a separate patch that goes in before yours.

 > -	iput(req->r_target_inode);
 > -	iput(req->r_new_inode);
 > +	ceph_iput_async(req->r_target_inode);
 > +	ceph_iput_async(req->r_new_inode);
 >  	if (req->r_dentry)
 >  		dput(req->r_dentry);
 >  	if (req->r_old_dentry)

3) ceph_mdsc_release_request(): these two dput() calls can still evict
an inode in the messenger when the request holds the last reference to
the dentry.

In a 45 s mixed workload with regular cache drops, 593 of 8447 evictions
still ran in the messenger with v3 (base: 1048 of 1180).  The stacks
came from here and from the dput() calls in handle_lease(), the latter
with s_mutex held.  After a session reset, shrink_dcache_parent() in
send_mds_reconnect() does the same, also with s_mutex held.

I saw only the evictions there, not a deadlock, and they are not new.
But the changelog says that the calls which may come through the
messenger are converted, so please either cover these as well or mention
them as remaining.  Note that it is not enough to pin the dentry's own
inode around dput(): I tried that, and dput() still evicted an inode in
the messenger from ceph_mdsc_release_request().

Thanks,
Xiubo
