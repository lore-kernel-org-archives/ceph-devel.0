Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507053;
	b=ZZw4bmHQXhlvFB9PVmfobqJyedlOpTNrh2MNnhw9zvjVdcci7KKwzCjQypKr7G2LbLnh
	 NmxJbH44RA7r5o2u68p7DMsy6j5+zdeEly+ns2BsGEkAqt6Vl5qths+Ftr982GFAY/XuG
	 8ZsuQpCIGk3L0qUIE32+Y6RbMUPKNOmlFKyq3/Z6cEE0M1NjFl4PnfrWNWhE1Y+9bbGa0
	 4HC8FI83259zDuSx4PVRw/LE4adVjDeuS7GdSSbLFh4bg+ZzlY3fNMqGPzcuM5fthTif1
	 Ew3Lbk3nYXxZLcRczCtUyayFfEX/xiYYEB2shmAb7MYJDuA4EA1iwX8ScHNYW+pHy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=61Pem3Kb/qV/s/jlCFwVF3t/U3ISZhxVxKVp0qA6c90=;
	b=4n2pb8vFC2SAo6GLGS9RREqLmEAna6qo44owhhe/7VRrhT+aL7hbO2LhdPNYL3KUItuD
	 WCY1e9OFxQGTXzoInG1ekGKC3k4hlO7vCltibQEEGlsS3tsS3ClxkDql5JAZ+d8R8wQpV
	 6mxGVaeouyCobF0pCg6ygn0Ah2UDINFq+lUHWj56vBDkhC2gl6XPfpJjH7YY1qmh2UKbC
	 2/gQGRCaAEZa4+jQKfFgQl1HliTIfnUtJWBncz0KKqA2QVhS60rCKnxogeA9gskP211KD
	 cqZUFpZTqaue8ibyDCGNvxfGqrfEQSv3x8apPankcPn18rgomKYMO8r4PwkqBUbGBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=NwC+mbjE;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B07D606A335
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 01:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B07D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=NwC+mbjE
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e3634b5so995796366b.1
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798507050; x=1799111850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61Pem3Kb/qV/s/jlCFwVF3t/U3ISZhxVxKVp0qA6c90=;
        b=NwC+mbjEtuP81f2682j3KAPRwS11XDb/tMlEOBBL3xNwtw8qOce9Q6z8hFX/fRTk8m
         WNcG8H+sD8yAzfli8GBAaSqcpzv4SBn+hMd/QGfvIThDwdrhPdooqYthdxKmXKx0KKNN
         Vazo40PuQO8LEmKw/TdrhNoPJZBg678KglN1waCvY0Vn61q0LhaYFI7SYTqXnKWC/H8d
         j58OHOGQJEhjD6gkOje13SQd0Jn5S2rCRqCa+ht6ezKw9Wd7GedkrLOr5/jfotV0wxaM
         C9Mq7CxAgxbRwC9Tpe92jYKfto66Q1CprodXww5MW3zRxkmkAr/yieVu+ei/uEeYikH/
         04vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507050; x=1799111850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61Pem3Kb/qV/s/jlCFwVF3t/U3ISZhxVxKVp0qA6c90=;
        b=QuDHq8s2c2Ae+xm8G8TWnviR4BRtCOBKVkxLul9uq8PdshMAwiP5bJihMcslXuF0W3
         9/b+mSjq8ztuPUkzfSk1ndeYncG0VxzwCW2/bGSyTcztus/Ud+1CPfuJcTviqHvDApZ6
         wvaV6ZrrL0S9dJlGqc/YTgwR1NbMGOcpIDPEL16qklYWPt76DdG3XaEFS1ZF1f6ZzJQA
         hJr7+OM82y4xcbH+PPU8SwSgz9zAMve0yIgEbRAWYzZgo9bHPz6zNNfU0eCDYUd6qdeL
         TLHhl+Tpe2tvOSaeVQ1Rp2VVSyTOfgR2PZfMhpZUlftBfzHTSyVwFuYtUoOKjYqb0bli
         N/eA==
X-Gm-Message-State: AB4q+uENuXpQGYxAdJ3Uk2s2kuTYd+q3T8an50dxnPDFHDoN3jxNSNXh
	gC2bPRBTsUNgmKjTKMPY7pvrbZFCB+5eRuF7pQ6QrFx45L47bUWzA3958f0B/jrsUkk=
X-Gm-Gg: AZFdTZfGzb3Xy6QR4RtK+hqqdRx0PqM32Cg/b1D2pGE9sp+cyi7wrJJOMXRJkx7siLp
	1TWxh6q8Pgv1m8wIchCMjiDVb61PYD57txUlB9W3kP+i7EVQgPgr1djMEC9xYyEzj3XnSmfkdcI
	/mdO3HBk9rBc2XbMXwQ9lxyBlbY86YPACgrnXmMLYEwaal246Zj4UstIt5pHggRsPnGJfhZBhzj
	2GSUMAUiP52K2qAUn5ZUm+CzipcV42O6CU+5UEyE4LYmBLRqrT5yVi2l4ITD6A2+lRYXJOATGa1
	rQ/KVxankRAk9WdCkcyovhIZuz9VEPECg/5Y21QjObyCxtvoOHVTZ9rwMb6mMy7DpLvRk+PWfzM
	JfnD/H9plOCITUmJ6dp/Lf8+McIXe7o5Tnzx7QoS0+TjuHtdLPdN3hzxIl7OKLrhM/mq1fHZAzL
	s5uwLnmDR2/T66mtwI/sxLKLd81b2Ka2zVimMaUZaET4PaHGgDRxnkOXoCdksrkh+muh/7o82l2
	mngxiKSYiFcaM4XcFWTbu2WUAjz/d/FPOG8iiAJ6sqcLfwApwFu7c5u/4ejrcb53RZJ4Nys8swX
	Xf5FTWg7cLFJcnHbC4MgxSuMt8WnFViyfgROkOGSRMtNe8QXKTFTxh753WbmQrvPbLYKeH7HIxD
	m1RtUu/aRjXbqhWtqlKSgWtjb76kKWMOUi8OBqTlBJRABQaunoRDTQh3dBf2GmoGjPdceWLvZ6H
	1tvkjz
X-Received: by 2002:a17:907:1a8a:b0:c34:c5e8:1dc5 with SMTP id a640c23a62f3a-c59ea80eba1mr1243598266b.20.1798507050271;
        Mon, 28 Dec 2026 17:17:30 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm20942715b3a.41.2026.12.28.17.17.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:17:29 -0800 (PST)
Message-ID: <4e4b04a4-6d2d-4245-b518-926466e88c6e@clyso.com>
Date: Tue, 29 Dec 2026 02:17:25 +0100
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
Subject: Re: [PATCH v2 1/2] libceph: keep a watch while its pool is full
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261227-libceph-backoff-unblock-pause-v2-0-a05e326b8ab5@uk.ibm.com>
 <20261227-libceph-backoff-unblock-pause-v2-1-a05e326b8ab5@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261227-libceph-backoff-unblock-pause-v2-1-a05e326b8ab5@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

On 12/27/26 10:59 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> When the PG of a watched object starts a new interval, or the connection
> to its OSD is reset, the client has to reconnect the watch, so
> send_linger() submits a RECONNECT.  A watch is a write, so while the
> cluster or the pool is full, __submit_request() holds the RECONNECT until
> there is space again.  send_linger_ping() stops only for PAUSERD, so the
> next ping goes out.  For the OSD the watch has not reconnected, so it
> fails the ping with -ETIMEDOUT and the watch is lost:
> 
>    rbd: rbd0: encountered watch error: -110
> 
> rbd then registers a new watch, but that is held as well, so the image
> has no watch until the pool has space.  Until then rbd isn't told that
> another client wants the exclusive lock or has removed a snapshot.
> 
> OSDs do take a RECONNECT on a full pool, because it adds no data.  Set
> CEPH_OSD_FLAG_FULL_TRY on a watch when it is reconnected, so that the
> RECONNECT is sent, and make target_should_be_paused() and
> abort_on_full_fn() respect FULL_TRY and FULL_FORCE, as __submit_request()
> already does.  Nothing else in the kernel sets these flags, so other
> requests are handled as before.
> On Sun, 27 Dec 2026 21:59:20 +0000, Alex Ainscow wrote:

> +		found = !req->r_linger && req->r_t.paused &&
> +			(req->r_t.flags & CEPH_OSD_FLAG_WRITE) &&

Thanks for picking this up.  The watches now survive a full pool here,
but this check in has_paused_write() misses two cases, and in both of
them an OSD with osd_debug_op_order set aborts with "out of order op".
testing without the series doesn't abort in either.

It only sees a write that is already paused when the RECONNECT is
created.  The write can also be paused, or dropped by the OSD, after
that, and then the RECONNECT, which now has FULL_TRY, overtakes it.

1) The pool becomes full while a backoff holds both.  rbd's lock request
    (tid 44) and the RECONNECT (tid 45) wait for a backoff on the PG, then
    the pool reaches its quota.  Only the lock request gets paused.  In
    osdc, before the backoff is lifted:

      44 osd1 rbd_header.1418e1c407c 0x400024 P call-lock/lock
      45 osd1 rbd_header.1418e1c407c 0xc00024   watch-reconnect

    and after:

      44 osd1 rbd_header.1418e1c407c 0x400024 P call-lock/lock

    Once the quota is removed, the lock request is sent and osd.1 dies:

      PrimaryLogPG.cc: 4346: ceph_abort_msg("out of order op")

    Each patch on its own doesn't abort here, only the two together.

2) Both are sent with an osdmap from before the pool was full.  The OSD
    drops the lock request, as your description says, but takes the
    RECONNECT because of FULL_TRY.  When the new map arrives, the lock
    request is paused, and it is sent after the quota is removed, with the
    same abort.  To hit this reliably I delayed ceph_osdc_handle_map() in
    the client until the OSD had handled both requests.

With osd_debug_op_order off (the default), case 1 doesn't abort: the OSD
just applies the two in the wrong order.

Checking for any earlier write that respects the full flags, paused or
not, fixes both:

		found = !req->r_linger && target_respects_full(&req->r_t) &&

The function then needs another name, I used has_write_respecting_full().

> +	if (lreq->is_watch && lreq->committed) {
> +		if (has_paused_write(lreq->osd, &lreq->t))
> +			lreq->t.flags &= ~CEPH_OSD_FLAG_FULL_TRY;

> So in that case the RECONNECT waits behind the write, and the watch
> can still be lost, as before.

It isn't quite as before when there is a backoff.  With the lock request
held on a full pool and a backoff that is then lifted, testing keeps the
watch, because the unblock sends both in order.  With the series both
stay held and the watch gets -110 (one run each).

I think this remaining case can be fixed too.  The lock request adds no
data either, and the OSD takes it on a full pool, so it doesn't have to
wait.  I tried passing

	CEPH_OSD_FLAG_WRITE | CEPH_OSD_FLAG_FULL_TRY

to ceph_osdc_call() for the lock, unlock, break_lock and set_cookie
calls in net/ceph/cls_lock_client.c, on top of the check above.  Watch
errors and OSD aborts, one row per test:

                                      testing   v2          v2 + both
   full pool, new interval            -110      ok          ok
   same, lock request held            -110      -110        ok
   same, held and backoff lifted      ok        -110        ok
   case 1                             ok        OSD abort   ok
   case 2                             -110      OSD abort   ok

Could you fix these cases in the next version?  The diff I tested, on top
of this series, is at the end of this mail, just for reference.  It passes
the tests in the table and those below, except that I ran it only with the
quota, not with the full ratio.  On a full pool I have only exercised the
lock call, not unlock, break_lock or set_cookie.

The rest works for me.  On testing 053f1aedbe7b with krbd, a KASAN and
lockdep kernel and Ceph 20.2.5:

- With the pool full, by quota and by the full ratio, none of the four
   watches gets an error, and in the full ratio run all four still answer
   a notify.  On testing one of them gets -110 and none answers.
- With abort_on_full, the RECONNECT no longer fails with -28.
- With "ceph osd set pause" and a backoff, the write completes only after
   the unpause.  On testing it completes when the backoff is lifted.
- fio with verification on rbd and CephFS while OSDs are killed and
   connections reset, lock handover to librbd, resize and snapshot
   notifies, map/unmap loops, and CephFS on a full pool behave the same
   with and without the series, with no KASAN report.

Thanks,
Xiubo

diff --git a/net/ceph/cls_lock_client.c b/net/ceph/cls_lock_client.c
index 2c8fefc1a721..7fbd0badde3e 100644
--- a/net/ceph/cls_lock_client.c
+++ b/net/ceph/cls_lock_client.c
@@ -73,8 +73,8 @@ int ceph_cls_lock(struct ceph_osd_client *osdc,
  	dout("%s lock_name %s type %d cookie %s tag %s desc %s flags 0x%x\n",
  	     __func__, lock_name, type, cookie, tag, desc, flags);
  	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "lock",
-			     CEPH_OSD_FLAG_WRITE, lock_op_page,
-			     lock_op_buf_size, NULL, NULL);
+			     CEPH_OSD_FLAG_WRITE | CEPH_OSD_FLAG_FULL_TRY,
+			     lock_op_page, lock_op_buf_size, NULL, NULL);

  	dout("%s: status %d\n", __func__, ret);
  	__free_page(lock_op_page);
@@ -123,8 +123,8 @@ int ceph_cls_unlock(struct ceph_osd_client *osdc,

  	dout("%s lock_name %s cookie %s\n", __func__, lock_name, cookie);
  	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "unlock",
-			     CEPH_OSD_FLAG_WRITE, unlock_op_page,
-			     unlock_op_buf_size, NULL, NULL);
+			     CEPH_OSD_FLAG_WRITE | CEPH_OSD_FLAG_FULL_TRY,
+			     unlock_op_page, unlock_op_buf_size, NULL, NULL);

  	dout("%s: status %d\n", __func__, ret);
  	__free_page(unlock_op_page);
@@ -178,8 +178,8 @@ int ceph_cls_break_lock(struct ceph_osd_client *osdc,
  	dout("%s lock_name %s cookie %s locker %s%llu\n", __func__, lock_name,
  	     cookie, ENTITY_NAME(*locker));
  	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "break_lock",
-			     CEPH_OSD_FLAG_WRITE, break_op_page,
-			     break_op_buf_size, NULL, NULL);
+			     CEPH_OSD_FLAG_WRITE | CEPH_OSD_FLAG_FULL_TRY,
+			     break_op_page, break_op_buf_size, NULL, NULL);

  	dout("%s: status %d\n", __func__, ret);
  	__free_page(break_op_page);
@@ -229,8 +229,8 @@ int ceph_cls_set_cookie(struct ceph_osd_client *osdc,
  	dout("%s lock_name %s type %d old_cookie %s tag %s new_cookie %s\n",
  	     __func__, lock_name, type, old_cookie, tag, new_cookie);
  	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "set_cookie",
-			     CEPH_OSD_FLAG_WRITE, cookie_op_page,
-			     cookie_op_buf_size, NULL, NULL);
+			     CEPH_OSD_FLAG_WRITE | CEPH_OSD_FLAG_FULL_TRY,
+			     cookie_op_page, cookie_op_buf_size, NULL, NULL);

  	dout("%s: status %d\n", __func__, ret);
  	__free_page(cookie_op_page);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5a0b217aaef9..69097b3d18ba 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3214,12 +3214,14 @@ static void linger_reconnect_cb(struct ceph_osd_request 
*req)
  }

  /*
- * Returns whether a write to the object of @t is waiting on @osd.  It keeps
- * its tid when it is sent, and OSDs expect the writes of a client to an
- * object in the order of their tids.
+ * Returns whether @osd has a write to the object of @t that waits, or would
+ * have to wait, for a full pool.  Even if it isn't paused now, it can still
+ * be paused, or dropped by the OSD, before it is done.  It keeps its tid when
+ * it is sent, and OSDs expect the writes of a client to an object in the
+ * order of their tids.
   */
-static bool has_paused_write(struct ceph_osd *osd,
-			     const struct ceph_osd_request_target *t)
+static bool has_write_respecting_full(struct ceph_osd *osd,
+				      const struct ceph_osd_request_target *t)
  {
  	struct rb_node *n;
  	bool found = false;
@@ -3229,8 +3231,7 @@ static bool has_paused_write(struct ceph_osd *osd,
  		const struct ceph_osd_request *req =
  		    rb_entry(n, struct ceph_osd_request, r_node);

-		found = !req->r_linger && req->r_t.paused &&
-			(req->r_t.flags & CEPH_OSD_FLAG_WRITE) &&
+		found = !req->r_linger && target_respects_full(&req->r_t) &&
  			!ceph_pg_compare(&req->r_t.pgid, &t->pgid) &&
  			req->r_t.target_oloc.pool_ns ==
  						t->target_oloc.pool_ns &&
@@ -3263,10 +3264,10 @@ static void send_linger(struct ceph_osd_linger_request 
*lreq)
  	 * A reconnect adds no data, so OSDs take it on a full pool.  If it
  	 * waited for space, the pings would still go out and the OSD would
  	 * fail them.  But it must not overtake a write to the object that
-	 * waits for space.
+	 * a full pool can hold back.
  	 */
  	if (lreq->is_watch && lreq->committed) {
-		if (has_paused_write(lreq->osd, &lreq->t))
+		if (has_write_respecting_full(lreq->osd, &lreq->t))
  			lreq->t.flags &= ~CEPH_OSD_FLAG_FULL_TRY;
  		else
  			lreq->t.flags |= CEPH_OSD_FLAG_FULL_TRY;

> Sending the RECONNECT without the flag would not be enough.  An OSD drops
> a write without FULL_TRY or FULL_FORCE, and doesn't reply, if the client
> sent it with an osdmap from before the pool was marked full.  A RECONNECT
> dropped like that would not be sent again while the pool is full, and the
> next ping would fail in the same way.
> 
> Don't set it while an older write to the object waits for space, such as
> rbd's request for the exclusive lock.  The write keeps its tid when it is
> sent, after the RECONNECT, and OSDs expect the writes of a client to an
> object in the order of their tids: with osd_debug_op_order set, as in
> teuthology, they abort with "out of order op".  The write can't have a
> new tid, because an OSD that has applied it already recognises it by its
> tid.  So in that case the RECONNECT waits behind the write, and the watch
> can still be lost, as before.
> 
> Set the flag on pings too, as OSDs order a ping like a write and can drop
> it as well.  A ping also copies ->paused from the watch.  Clear that, as a
> ping never waits for space, so that the next patch doesn't leave a ping
> unsent when a backoff is lifted.
> 
> A new watch still waits for space, and "rbd map" can be killed while it
> waits.  If the new watch were sent, "rbd map" of an image with the
> exclusive-lock feature would go on to take the lock, which is a write and
> is held as well.  Killed there, it would hang until the pool has space,
> because rbd_add_acquire_lock() waits for the lock work to finish.
> 
> Claude Code, an AI coding assistant, wrote this patch and its description
> and ran the tests, with the Claude Opus 5.6 model.
> 
> Reported-by: Xiubo Li <xiubo.li@clyso.com>
> Link: https://lore.kernel.org/r/553611cd-21a4-4d6c-a2cc-1b0d4a870543@clyso.com
> Fixes: 922dab613417 ("libceph, rbd: ceph_osd_linger_request, watch/notify v2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
>   net/ceph/osd_client.c | 67 +++++++++++++++++++++++++++++++++++++++++++++------
>   1 file changed, 60 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 683695e38ffb..8ef462b7051f 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -1528,6 +1528,17 @@ static bool pool_full(struct ceph_osd_client *osdc, s64 pool_id)
>   	return __pool_full(pi);
>   }
>   
> +/*
> + * Returns whether a request has to wait (or fail, with abort_on_full)
> + * while the cluster or its pool is full.
> + */
> +static bool target_respects_full(const struct ceph_osd_request_target *t)
> +{
> +	return (t->flags & CEPH_OSD_FLAG_WRITE) &&
> +	       !(t->flags & (CEPH_OSD_FLAG_FULL_TRY |
> +			     CEPH_OSD_FLAG_FULL_FORCE));
> +}
> +
>   /*
>    * Returns whether a request should be blocked from being sent
>    * based on the current osdmap and osd_client settings.
> @@ -1537,13 +1548,14 @@ static bool target_should_be_paused(struct ceph_osd_client *osdc,
>   				    struct ceph_pg_pool_info *pi)
>   {
>   	bool pauserd = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSERD);
> -	bool pausewr = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSEWR) ||
> -		       ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
> -		       __pool_full(pi);
> +	bool pausewr = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSEWR);
> +	bool full = ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
> +		    __pool_full(pi);
>   
>   	WARN_ON(pi->id != t->target_oloc.pool);
>   	return ((t->flags & CEPH_OSD_FLAG_READ) && pauserd) ||
>   	       ((t->flags & CEPH_OSD_FLAG_WRITE) && pausewr) ||
> +	       (target_respects_full(t) && full) ||
>   	       (osdc->osdmap->epoch < osdc->epoch_barrier);
>   }
>   
> @@ -2500,9 +2512,7 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
>   		dout("req %p pauserd\n", req);
>   		req->r_t.paused = true;
>   		maybe_request_map(osdc);
> -	} else if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
> -		   !(req->r_flags & (CEPH_OSD_FLAG_FULL_TRY |
> -				     CEPH_OSD_FLAG_FULL_FORCE)) &&
> +	} else if (target_respects_full(&req->r_t) &&
>   		   (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
>   		    pool_full(osdc, req->r_t.base_oloc.pool))) {
>   		dout("req %p full/pool_full\n", req);
> @@ -2730,7 +2740,7 @@ static int abort_on_full_fn(struct ceph_osd_request *req, void *arg)
>   	struct ceph_osd_client *osdc = req->r_osdc;
>   	bool *victims = arg;
>   
> -	if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
> +	if (target_respects_full(&req->r_t) &&
>   	    (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
>   	     pool_full(osdc, req->r_t.base_oloc.pool))) {
>   		if (!*victims) {
> @@ -3203,6 +3213,33 @@ static void linger_reconnect_cb(struct ceph_osd_request *req)
>   	linger_put(lreq);
>   }
>   
> +/*
> + * Returns whether a write to the object of @t is waiting on @osd.  It keeps
> + * its tid when it is sent, and OSDs expect the writes of a client to an
> + * object in the order of their tids.
> + */
> +static bool has_paused_write(struct ceph_osd *osd,
> +			     const struct ceph_osd_request_target *t)
> +{
> +	struct rb_node *n;
> +	bool found = false;
> +
> +	mutex_lock(&osd->lock);
> +	for (n = rb_first(&osd->o_requests); n && !found; n = rb_next(n)) {
> +		const struct ceph_osd_request *req =
> +		    rb_entry(n, struct ceph_osd_request, r_node);
> +
> +		found = !req->r_linger && req->r_t.paused &&
> +			(req->r_t.flags & CEPH_OSD_FLAG_WRITE) &&
> +			!ceph_pg_compare(&req->r_t.pgid, &t->pgid) &&
> +			req->r_t.target_oloc.pool_ns ==
> +						t->target_oloc.pool_ns &&
> +			!strcmp(req->r_t.target_oid.name, t->target_oid.name);
> +	}
> +	mutex_unlock(&osd->lock);
> +	return found;
> +}
> +
>   static void send_linger(struct ceph_osd_linger_request *lreq)
>   {
>   	struct ceph_osd_client *osdc = lreq->osdc;
> @@ -3222,6 +3259,19 @@ static void send_linger(struct ceph_osd_linger_request *lreq)
>   		ceph_osdc_put_request(req);
>   	}
>   
> +	/*
> +	 * A reconnect adds no data, so OSDs take it on a full pool.  If it
> +	 * waited for space, the pings would still go out and the OSD would
> +	 * fail them.  But it must not overtake a write to the object that
> +	 * waits for space.
> +	 */
> +	if (lreq->is_watch && lreq->committed) {
> +		if (has_paused_write(lreq->osd, &lreq->t))
> +			lreq->t.flags &= ~CEPH_OSD_FLAG_FULL_TRY;
> +		else
> +			lreq->t.flags |= CEPH_OSD_FLAG_FULL_TRY;
> +	}
> +
>   	req = ceph_osdc_alloc_request(osdc, NULL, 1, true, GFP_NOIO);
>   	BUG_ON(!req);
>   
> @@ -3313,6 +3363,9 @@ static void send_linger_ping(struct ceph_osd_linger_request *lreq)
>   	BUG_ON(!req);
>   
>   	target_copy(&req->r_t, &lreq->t);
> +	/* a ping never waits for space, whatever lreq->t says */
> +	req->r_flags |= CEPH_OSD_FLAG_FULL_TRY;
> +	req->r_t.paused = false;
>   	osd_req_op_watch_init(req, 0, CEPH_OSD_WATCH_OP_PING, lreq->linger_id,
>   			      lreq->register_gen);
>   	req->r_callback = linger_ping_cb;
> 

