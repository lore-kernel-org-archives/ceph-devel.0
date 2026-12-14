Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250701;
	b=OAdRchmzOcI9aU0GzxXdMSASa+Pl7Ms1LdIJxtO/AKAXXde1MKZfaoYrG7lMf6AR4rXI
	 nqr47eooA/xgS2JqoWtKo8Kv+a7NQnRnOYdGtulBHPMlHHZJGa1d4f6n2nXpn9efBc1Aj
	 H/4JYBQSs6M/xu+06zo1Jn2Jwq74DbYTlHyPMxDsqtOadJcgeRYlF1gaTpwf5+q4OmnIp
	 u2zbJi7Ry7bxDx5JVvYSUloUHwYB1zrbziaMpENe/DJullnvRSHr4mp37anTMHLC/dbuw
	 z6dIQl3dbNfJqv6jQHfChG2IxrSbHIR8fZJOVgT7o/uC6hbAN2Qjy/cq9rFA3oS1lug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YciDc6CALJfaEjkLbhA9zD6fyRNRSSRyYwSfuZpO/ok=;
	b=gPTmZeWKwypBR6kkIkDsahoufXcobkYqU7oEVBsqlZiIFnlC2M3B1qPR9bnAMK6MPtdU
	 xOVYS++tOP5lvFFE/yu+dnjt5E/cWTPvLucOB9H+jNyIFlUPG4B+8K64NFNImVJGpgx6T
	 woIsIvg6QlmuZsQdDlKi0e+0z97BN30OhAoNLsSiCrJRswZrNHT5zE8LqENOvU9uXLfTe
	 9sHJYPK+inqxt4u/kIpaTo8e5jK8jdDR6RomalzA563Ws1lmojpkf9N9feMdPtrbI0r0X
	 f89fnDDAZvGIfdiglZHlz7q9c7L5012KBCOF5TkrIe3IG/31mI3pT9bcFRliX0kBvjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKas5Nsl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686EA606A339;
	Mon, 14 Dec 2026 12:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKas5Nsl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797250701;
	b=RH5DIkDMgIQZAioLEcPuO5PlZkdSSlJHaEz7HgSQAhKinndyNftaSWJ+NCe26E59XqB9
	 5vjUhWBFXI4JCskkluycSB5BZmlYdPKVID4Bj7PXpng6G4xghQVnwJz4Zrw3Mzm8I9UFU
	 74srwNpX7M9HIUvbR6aVVSwDURy/2JMctvzoeqAPf98fFEOM0R4sE/jyrKR10XXPZT7KO
	 /XRTNz+1/5VexacRLacaQ891pe8+V5SUyu4gO2XpZstDjFAm0dhvZOFmqjsaW/iS0K0l/
	 FrxDC1X0slWNMLHInAhjqX6bHJG1c/dLswkwleXDXotR7v47F3AizTOks0rkr34qEDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YciDc6CALJfaEjkLbhA9zD6fyRNRSSRyYwSfuZpO/ok=;
	b=jb5KTB1JmV8E/26a9e48XHD2VmuLQHXBNgn64/gRqyjfy+ayRxgEtb1xH9VJqPLaaVau
	 Kyv6H/Tlq+d8osDyR1UMELsm1weEHlVEvE98hk/RLK+FXszeaBgCzdboRZCSNTZjaoQY+
	 pU7tbLhZ7kqr1HvDIdgt9HhTPVzrQ99BxM8C/SO3/dgInXDSGYOeZA256HnbuBeT2W3Er
	 o0K0RoYZRLxmdXkb2o6ZYRgLWMVZD2DaHb6rouzD51jMlYUu/IkreGDSQahnqOOdmHV/6
	 u2yK21VlgVvIMM+6KjP8X4W5Xy5j3Yh6Vf+wprYPIqENCefRoaWcmxOPSBYG6bVU0pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 350B01F01565;
	Mon, 14 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250700;
	bh=YciDc6CALJfaEjkLbhA9zD6fyRNRSSRyYwSfuZpO/ok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PKas5Nslp0rS7fCj0IJOWauzwcZnFLdTLPG3uMIa3hntIvy1gb+P6BvhV1chAdzYr
	 gSc0HjgougD6OjQs5usMTFTO/K/yE9EEPaP+xkTtces9dgswah0+QDBj0cuTJk5oUd
	 X17CRW20HI5jL86VDosInluouqmChJiPSWpyL5TYfti1YgYsO3YZ4Do8q5FyVAXHAn
	 X6tC/P/Hkckobrzd3hdIx9kRzHAwLOVVSZ2m5XivsKLl5vwPdlH8/f7aaBQeJGkbxp
	 iwZKdHKZl3YWnCVAzI//sPbUS7jwhsTXn8MgSg8KYrNU0Ab4xWwviaChEFqWtamIQQ
	 u55NfKIt00d9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3FC853B81;
	Mon, 14 Dec 2026 12:18:18 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 13:18:11 +0100
Subject: [PATCH v4 3/5] libceph: get a full osdmap after failing to apply
 an incremental
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-libceph-upmap-primary-v4-3-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797250693; l=23730;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=OcAU6OvF5xt5QUpNlHBoEMO/3PLlOKgLWvmlQRR+bOg=;
 b=7DracBBE27eIrJHMVDoh7Mo4FwGFiKnOZ4YlrW/Msz1l3O/QWCqfiDn7fYsR7ON/dvFC6Ah8v
 LuQODfMlRoQBoXIbN/kTfEYCQDMNejtaC9YmwFKvtT6t3Gd17on++uk
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

osdmap_apply_incremental() updates the map in place and advances its
epoch before it decodes new_pools, new_pg_temp, new_pg_upmap_items and
the like, each of which can fail, with -ENOMEM in particular.  On
failure the map is left half updated at the new epoch.  Any repeat of
that epoch is then ignored, the next incrementals are applied on top
of it, and whatever was missed stays missed until a full map happens
to replace it, while requests are routed with it.  This has been so
since incremental maps were first applied in place.

Instead, mark the map invalid when an incremental fails to apply, for
any error, also one hit before the map was changed.  While it is
invalid, pause new requests as for an epoch barrier, ignore
incrementals, and ask the monitor for its latest full map (subscribing
from epoch 0), taking it also at the epoch of the invalid one, but not
an older one.  Once it arrives, recalculate all requests as after a gap
in the maps.  If the full map cannot be decoded either, ask again from
the periodic timeout work, once per osd_keepalive_timeout, so that a
map that keeps failing does not turn into a request loop.

The invalid map must not be trusted to tell that a pool is gone
either.  Its epoch is already advanced, so a monitor reply to a pool
check names that epoch as the latest, and __decode_pools() removes a
pool whose new_pools entry it fails to decode, also one that exists.
Requests to such a pool failed with -ENOENT at once: rbd writes got
I/O errors, reads of an existing object returned zeroes, the header
watch could not be reestablished, and a map with an existing client
reported the pool as missing.  So, while the map is invalid:

  - check_pool_dne() and check_linger_pool_dne() decide nothing and
    leave it to scan_requests() once the full map is installed;
  - kick_requests() links a request whose pool is missing to the
    homeless OSD before it checks the pool, so that it is scanned
    again rather than left on no list at all, also if a map check
    for it completes while the map is invalid;
  - ceph_wait_for_latest_osdmap() does not take the invalid map as
    the latest one, also if the monitor reported an older epoch as
    the newest; it waits for the full map for what is left of its
    timeout.

Nor are its FULL flags trusted: with abort_on_full, a later message
whose incrementals were ignored made ceph_osdc_abort_on_full() fail
writes with -ENOSPC to a pool that was no longer full.  The same goes
for ceph_write_iter(), which checks the flags itself before it takes
caps: it does not fail a write on the flags of an invalid map.  If
they say full, it waits for the full map first, before it takes the
inode lock, for up to mount_timeout, so that a write to a pool that
is still full gets -ENOSPC.  If no full map came by then, it goes on
without the check rather than fail the write: the OSD requests of the
write are held back until the map is valid anyway.
ceph_osdc_abort_requests() ends that wait with the abort error, so
that a forced umount does not have to wait for it.

calc_target() also forgets the acting set when the pool is missing,
as for a new target: when the pool comes back with the full map and
its PG maps to the same OSDs, the request is otherwise left on the
homeless OSD forever.

Tested by injecting -ENOMEM into the decoding of a new
pg_upmap_primary entry (the next patch adds that decoder), then
reading the 31 objects of the PG from a krbd device:

  +-------------------------------------+--------------+---------+
  |                                     | before       | after   |
  +-------------------------------------+--------------+---------+
  | pg_upmap_primary in the kernel map  | missing      | present |
  | ... after a later incremental       | missing      | present |
  | reads completed                     | 0/31         | 31/31   |
  | OSD log                             | misdirected  | clean   |
  +-------------------------------------+--------------+---------+

Before, the reads went to the old primary, which dropped them as
misdirected, and they completed only after that OSD was marked down.
With every full map failing to decode as well, the client asked for
one every 5 seconds (3 failed full maps in 10 seconds), and took the
next one once the injection stopped.

And by injecting -ENOMEM into the new_pools entry of the pool of a
mapped krbd image ("ceph osd pool set-quota"), with the next 3 full
maps failing too:

  +--------------------------------------+-------------+-------------+
  | while the map is invalid             | without the | with them   |
  |                                      | pool checks |             |
  +--------------------------------------+-------------+-------------+
  | new read of written data             | zeroes      | data, ~14s  |
  | new write                            | EIO         | ok, ~14s    |
  | read in flight, inc N-1 moves its PG | zeroes      | data, ~18s  |
  | primary, inc N fails (same message)  |             |             |
  | header watch reconnect               | lost for    | back after  |
  |                                      | good        | the full map|
  | map another image of the pool        | ENOENT      | ok, ~15s    |
  +--------------------------------------+-------------+-------------+

And with abort_on_full, a pool whose FULL flag a failed incremental
did not get to clear, and "ceph osd pause" so that incrementals keep
coming while the map is invalid: a write after the flag was cleared
in the cluster failed with ENOSPC before, and completed once the full
map was installed after.

And a CephFS write to a file whose data pool was full (max_objects
quota) when an incremental failed at another pool, after the quota was
lifted in the cluster, with the next full maps failing too for about
20 seconds (KASAN kernel, 5-OSD cluster):

  +--------------------------------+-------------+------------------+
  |                                | FULL flags  | waiting for the  |
  |                                | of the      | full map         |
  |                                | invalid map |                  |
  +--------------------------------+-------------+------------------+
  | write(2)                       | ENOSPC at   | ok after 20 s    |
  |                                | once        |                  |
  | ... with mount_timeout=5       |             | ok after 5.5 s   |
  | ... with SIGTERM after 3 s     |             | interrupted, 3 s |
  | ... with umount -f after 2 s   |             | EIO after 2 s    |
  +--------------------------------+-------------+------------------+

With mount_timeout=5 the write went on while the map was still
invalid.  A write while the pool was really full still got ENOSPC,
and one while the invalid map did not say full went on at once.

Breaking the exclusive lock of a dead librbd client from krbd, which
blocklists it and then waits for the latest map without a timeout
(ceph_monc_blocklist_add()), works with this as it does without.

A pool really deleted still fails I/O with ENOENT within a second.

Reported-by: Alex Markuze <amarkuze@redhat.com>
Link: https://lore.kernel.org/all/20261202131101.582425-1-amarkuze@redhat.com/
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/file.c                  |  28 ++++++-
 include/linux/ceph/osd_client.h |   3 +
 net/ceph/ceph_common.c          |  29 +++++++-
 net/ceph/debugfs.c              |   5 +-
 net/ceph/osd_client.c           | 160 +++++++++++++++++++++++++++++++++-------
 5 files changed, 192 insertions(+), 33 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..998aa83c6b5b 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -2461,6 +2461,7 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	ssize_t count, written = 0;
 	int err, want = 0, got;
 	bool direct_lock = false;
+	bool map_valid;
 	u32 map_flags;
 	u64 pool_flags;
 	loff_t pos;
@@ -2479,6 +2480,27 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if ((iocb->ki_flags & (IOCB_DIRECT | IOCB_APPEND)) == IOCB_DIRECT)
 		direct_lock = true;
 
+	/*
+	 * The FULL flags of an invalid osdmap may be stale, so do not fail
+	 * the write on them below.  If they say full, wait for the full
+	 * map that replaces it first, so that a write to a pool that is
+	 * still full gets -ENOSPC.  If it does not come in time, go on
+	 * rather than fail the write: its OSD requests are held back
+	 * until the map is valid anyway.
+	 */
+	down_read(&osdc->lock);
+	map_valid = !osdc->osdmap_invalid;
+	map_flags = osdc->osdmap->flags;
+	pool_flags = ceph_pg_pool_flags(osdc->osdmap, ci->i_layout.pool_id);
+	up_read(&osdc->lock);
+	if (!map_valid && ((map_flags & CEPH_OSDMAP_FULL) ||
+			   (pool_flags & CEPH_POOL_FLAG_FULL))) {
+		err = ceph_osdc_wait_map_valid(osdc,
+					fsc->client->options->mount_timeout);
+		if (err && err != -ETIMEDOUT)
+			goto out_unlocked;
+	}
+
 retry_snap:
 	err = direct_lock ? ceph_start_io_direct(inode) :
 			    ceph_start_io_write(inode);
@@ -2509,12 +2531,14 @@ static ssize_t ceph_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out;
 	}
 
+	/* the FULL flags of an invalid map may be stale, see above */
 	down_read(&osdc->lock);
+	map_valid = !osdc->osdmap_invalid;
 	map_flags = osdc->osdmap->flags;
 	pool_flags = ceph_pg_pool_flags(osdc->osdmap, ci->i_layout.pool_id);
 	up_read(&osdc->lock);
-	if ((map_flags & CEPH_OSDMAP_FULL) ||
-	    (pool_flags & CEPH_POOL_FLAG_FULL)) {
+	if (map_valid && ((map_flags & CEPH_OSDMAP_FULL) ||
+			  (pool_flags & CEPH_POOL_FLAG_FULL))) {
 		err = -ENOSPC;
 		goto out;
 	}
diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index ecaffed2db45..9b12cb73dab4 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -412,6 +412,7 @@ struct ceph_osd_client {
 	struct list_head       osd_lru;       /* idle osds */
 	spinlock_t             osd_lru_lock;
 	u32		       epoch_barrier;
+	bool		       osdmap_invalid; /* need a full map */
 	struct ceph_osd        homeless_osd;
 	atomic64_t             last_tid;      /* tid of last request */
 	u64                    last_linger_id;
@@ -586,6 +587,8 @@ extern void ceph_osdc_sync(struct ceph_osd_client *osdc);
 extern void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc);
 extern void ceph_osdc_flush_completions(struct ceph_osd_client *osdc);
 void ceph_osdc_maybe_request_map(struct ceph_osd_client *osdc);
+int ceph_osdc_wait_map_valid(struct ceph_osd_client *osdc,
+			     unsigned long timeout);
 
 int ceph_osdc_call(struct ceph_osd_client *osdc,
 		   struct ceph_object_id *oid,
diff --git a/net/ceph/ceph_common.c b/net/ceph/ceph_common.c
index 67e88f30409d..45d717d1a815 100644
--- a/net/ceph/ceph_common.c
+++ b/net/ceph/ceph_common.c
@@ -862,18 +862,41 @@ EXPORT_SYMBOL(ceph_open_session);
 int ceph_wait_for_latest_osdmap(struct ceph_client *client,
 				unsigned long timeout)
 {
+	struct ceph_osd_client *osdc = &client->osdc;
+	unsigned long started = jiffies;
 	u64 newest_epoch;
+	bool have;
 	int ret;
 
 	ret = ceph_monc_get_version(&client->monc, "osdmap", &newest_epoch);
 	if (ret)
 		return ret;
 
-	if (client->osdc.osdmap->epoch >= newest_epoch)
+	/* an invalid map can be at the newest epoch without its contents */
+	down_read(&osdc->lock);
+	have = osdc->osdmap->epoch >= newest_epoch && !osdc->osdmap_invalid;
+	up_read(&osdc->lock);
+	if (have)
 		return 0;
 
-	ceph_osdc_maybe_request_map(&client->osdc);
-	return ceph_monc_wait_osdmap(&client->monc, newest_epoch, timeout);
+	ceph_osdc_maybe_request_map(osdc);
+	ret = ceph_monc_wait_osdmap(&client->monc, newest_epoch, timeout);
+	if (ret)
+		return ret;
+
+	/*
+	 * monc is told of a map only once it is valid, but the newest
+	 * epoch can be older than an invalid map, e.g. if the monitor
+	 * replied before the epoch that failed to apply was committed:
+	 * wait for the full map to replace it then, for what is left of
+	 * the timeout.
+	 */
+	if (timeout) {
+		unsigned long elapsed = jiffies - started;
+
+		timeout = elapsed < timeout ? timeout - elapsed : 1;
+	}
+	return ceph_osdc_wait_map_valid(osdc, timeout);
 }
 EXPORT_SYMBOL(ceph_wait_for_latest_osdmap);
 
diff --git a/net/ceph/debugfs.c b/net/ceph/debugfs.c
index 20674e5d2711..79c9714cfda9 100644
--- a/net/ceph/debugfs.c
+++ b/net/ceph/debugfs.c
@@ -71,8 +71,9 @@ static int osdmap_show(struct seq_file *s, void *p)
 	if (map == NULL)
 		goto out_unlock;
 
-	seq_printf(s, "epoch %u barrier %u flags 0x%x\n", map->epoch,
-			osdc->epoch_barrier, map->flags);
+	seq_printf(s, "epoch %u barrier %u flags 0x%x%s\n", map->epoch,
+		   osdc->epoch_barrier, map->flags,
+		   osdc->osdmap_invalid ? " invalid" : "");
 
 	for (n = rb_first(&map->pg_pools); n; n = rb_next(n)) {
 		struct ceph_pg_pool_info *pi =
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 276e2a78c338..4533c06b91b6 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1545,7 +1545,8 @@ static bool target_should_be_paused(struct ceph_osd_client *osdc,
 	WARN_ON(pi->id != t->target_oloc.pool);
 	return ((t->flags & CEPH_OSD_FLAG_READ) && pauserd) ||
 	       ((t->flags & CEPH_OSD_FLAG_WRITE) && pausewr) ||
-	       (osdc->osdmap->epoch < osdc->epoch_barrier);
+	       (osdc->osdmap->epoch < osdc->epoch_barrier) ||
+	       osdc->osdmap_invalid;
 }
 
 static int pick_random_replica(const struct ceph_osds *acting)
@@ -1640,11 +1641,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 
 	t->epoch = osdc->osdmap->epoch;
 	pi = ceph_pg_pool_by_id(osdc->osdmap, t->base_oloc.pool);
-	if (!pi) {
-		t->osd = CEPH_HOMELESS_OSD;
-		ct_res = CALC_TARGET_POOL_DNE;
-		goto out;
-	}
+	if (!pi)
+		goto pool_dne;
 
 	force_resend = target_force_resend(osdc, t, pi);
 
@@ -1658,11 +1656,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			t->target_oloc.pool = pi->write_tier;
 
 		pi = ceph_pg_pool_by_id(osdc->osdmap, t->target_oloc.pool);
-		if (!pi) {
-			t->osd = CEPH_HOMELESS_OSD;
-			ct_res = CALC_TARGET_POOL_DNE;
-			goto out;
-		}
+		if (!pi)
+			goto pool_dne;
 
 		/*
 		 * The monitor bumps the resend epoch of the pool whose
@@ -1765,6 +1760,18 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		ct_res = CALC_TARGET_NEED_RESEND;
 	else
 		ct_res = CALC_TARGET_NO_ACTION;
+	goto out;
+
+pool_dne:
+	/*
+	 * Forget the mapping as well, as for a new target.  A pool that
+	 * is missing only from an invalid map (see osdmap_invalid) comes
+	 * back with the full map, and the request must then be sent
+	 * again, also if its PG still maps to the same OSDs.
+	 */
+	t->osd = CEPH_HOMELESS_OSD;
+	ceph_osds_init(&t->acting);
+	ct_res = CALC_TARGET_POOL_DNE;
 
 out:
 	dout("%s t %p -> %d%d%d%d ct_res %d osd%d\n", __func__, t, unpaused,
@@ -2416,6 +2423,7 @@ static void send_request(struct ceph_osd_request *req)
 static void maybe_request_map(struct ceph_osd_client *osdc)
 {
 	bool continuous = false;
+	u32 epoch;
 
 	verify_osdc_locked(osdc);
 	WARN_ON(!osdc->osdmap->epoch);
@@ -2429,8 +2437,10 @@ static void maybe_request_map(struct ceph_osd_client *osdc)
 		dout("%s osdc %p onetime\n", __func__, osdc);
 	}
 
-	if (ceph_monc_want_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
-			       osdc->osdmap->epoch + 1, continuous))
+	/* epoch 0 asks for the latest full map */
+	epoch = osdc->osdmap_invalid ? 0 : osdc->osdmap->epoch + 1;
+	if (ceph_monc_want_map(&osdc->client->monc, CEPH_SUB_OSDMAP, epoch,
+			       continuous))
 		ceph_monc_renew_subs(&osdc->client->monc);
 }
 
@@ -2463,9 +2473,11 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	if (osdc->abort_err) {
 		dout("req %p abort_err %d\n", req, osdc->abort_err);
 		err = osdc->abort_err;
-	} else if (osdc->osdmap->epoch < osdc->epoch_barrier) {
-		dout("req %p epoch %u barrier %u\n", req, osdc->osdmap->epoch,
-		     osdc->epoch_barrier);
+	} else if (osdc->osdmap->epoch < osdc->epoch_barrier ||
+		   osdc->osdmap_invalid) {
+		dout("req %p epoch %u barrier %u invalid %d\n", req,
+		     osdc->osdmap->epoch, osdc->epoch_barrier,
+		     osdc->osdmap_invalid);
 		req->r_t.paused = true;
 		maybe_request_map(osdc);
 	} else if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
@@ -2658,15 +2670,18 @@ void ceph_osdc_abort_requests(struct ceph_osd_client *osdc, int err)
 	dout("%s osdc %p err %d\n", __func__, osdc, err);
 	down_write(&osdc->lock);
 	for_each_request(osdc, abort_fn, &err);
-	osdc->abort_err = err;
+	WRITE_ONCE(osdc->abort_err, err);
 	up_write(&osdc->lock);
+
+	/* for ceph_osdc_wait_map_valid() */
+	wake_up_all(&osdc->client->auth_wq);
 }
 EXPORT_SYMBOL(ceph_osdc_abort_requests);
 
 void ceph_osdc_clear_abort_err(struct ceph_osd_client *osdc)
 {
 	down_write(&osdc->lock);
-	osdc->abort_err = 0;
+	WRITE_ONCE(osdc->abort_err, 0);
 	up_write(&osdc->lock);
 }
 EXPORT_SYMBOL(ceph_osdc_clear_abort_err);
@@ -2744,6 +2759,19 @@ static void check_pool_dne(struct ceph_osd_request *req)
 	verify_osdc_wrlocked(osdc);
 	WARN_ON(!map->epoch);
 
+	/*
+	 * An invalid map may lack the pool only because the incremental
+	 * that failed to apply did not get to it, while its epoch is
+	 * already the one the monitor reports as the latest.  Decide
+	 * once the full map has replaced it: scan_requests() gets back
+	 * here then.
+	 */
+	if (osdc->osdmap_invalid) {
+		dout("%s req %p tid %llu map invalid\n", __func__, req,
+		     req->r_tid);
+		return;
+	}
+
 	if (req->r_attempts) {
 		/*
 		 * We sent a request earlier, which means that
@@ -3387,6 +3415,13 @@ static void check_linger_pool_dne(struct ceph_osd_linger_request *lreq)
 	verify_osdc_wrlocked(osdc);
 	WARN_ON(!map->epoch);
 
+	/* see check_pool_dne() */
+	if (osdc->osdmap_invalid) {
+		dout("%s lreq %p linger_id %llu map invalid\n", __func__,
+		     lreq, lreq->linger_id);
+		return;
+	}
+
 	if (lreq->register_gen) {
 		lreq->map_dne_bound = map->epoch;
 		dout("%s lreq %p linger_id %llu pool disappeared\n", __func__,
@@ -3579,6 +3614,16 @@ static void handle_timeout(struct work_struct *work)
 	if (atomic_read(&osdc->num_homeless) || !list_empty(&slow_osds))
 		maybe_request_map(osdc);
 
+	/*
+	 * Ask for the full map again if the last one could not be
+	 * decoded either, once per tick rather than right away, so a
+	 * map that keeps failing does not turn into a request loop.
+	 */
+	if (osdc->osdmap_invalid) {
+		maybe_request_map(osdc);
+		ceph_monc_renew_subs(&osdc->client->monc);
+	}
+
 	while (!list_empty(&slow_osds)) {
 		struct ceph_osd *osd = list_first_entry(&slow_osds,
 							struct ceph_osd,
@@ -4135,14 +4180,16 @@ static int handle_one_map(struct ceph_osd_client *osdc,
 				WARN_ON(pi->was_full);
 		}
 
-		if (osdc->osdmap->epoch &&
-		    osdc->osdmap->epoch + 1 < newmap->epoch) {
+		if ((osdc->osdmap->epoch &&
+		     osdc->osdmap->epoch + 1 < newmap->epoch) ||
+		    osdc->osdmap_invalid) {
 			WARN_ON(incremental);
 			skipped_map = true;
 		}
 
 		ceph_osdmap_destroy(osdc->osdmap);
 		osdc->osdmap = newmap;
+		WRITE_ONCE(osdc->osdmap_invalid, false);
 	}
 
 	was_full &= !ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL);
@@ -4185,6 +4232,14 @@ static void kick_requests(struct ceph_osd_client *osdc,
 			ct_res = calc_target(osdc, &req->r_t, false);
 			if (ct_res == CALC_TARGET_POOL_DNE) {
 				erase_request(need_resend, req);
+				/*
+				 * Link it to the homeless OSD, so that it is
+				 * scanned again if check_pool_dne() does not
+				 * complete it.
+				 */
+				link_request(lookup_create_osd(osdc,
+							       req->r_t.osd,
+							       true), req);
 				check_pool_dne(req);
 			}
 		}
@@ -4259,14 +4314,27 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
 		epoch = ceph_decode_32(&p);
 		maplen = ceph_decode_32(&p);
 		ceph_decode_need(&p, end, maplen, bad);
-		if (osdc->osdmap->epoch &&
+		if (osdc->osdmap->epoch && !osdc->osdmap_invalid &&
 		    osdc->osdmap->epoch + 1 == epoch) {
 			dout("applying incremental map %u len %d\n",
 			     epoch, maplen);
 			err = handle_one_map(osdc, p, p + maplen, true,
 					     &need_resend, &need_resend_linger);
-			if (err)
+			if (err) {
+				/*
+				 * The map may have been changed in part,
+				 * and a repeat of this epoch would not be
+				 * applied: stop routing requests with it
+				 * until a full map replaces it.  This is
+				 * done for any error, also for one hit
+				 * before the map was changed.
+				 */
+				pr_err("osdc failed to apply incremental map %u, requesting a full map\n",
+				       epoch);
+				WRITE_ONCE(osdc->osdmap_invalid, true);
+				maybe_request_map(osdc);
 				goto bad;
+			}
 			handled_incremental = true;
 		} else {
 			dout("ignoring incremental map %u len %d\n",
@@ -4289,7 +4357,9 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
 		if (nr_maps > 1) {
 			dout("skipping non-latest full map %u len %d\n",
 			     epoch, maplen);
-		} else if (osdc->osdmap->epoch >= epoch) {
+		} else if (osdc->osdmap->epoch > epoch ||
+			   (osdc->osdmap->epoch == epoch &&
+			    !osdc->osdmap_invalid)) {
 			dout("skipping full map %u len %d, "
 			     "older than our %u\n", epoch, maplen,
 			     osdc->osdmap->epoch);
@@ -4320,9 +4390,15 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osdc, struct ceph_msg *msg)
 
 	kick_requests(osdc, &need_resend, &need_resend_linger);
 
-	ceph_osdc_abort_on_full(osdc);
-	ceph_monc_got_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
-			  osdc->osdmap->epoch);
+	/*
+	 * Keep asking for the full map while the current one is invalid,
+	 * and do not take FULL flags from it either.
+	 */
+	if (!osdc->osdmap_invalid) {
+		ceph_osdc_abort_on_full(osdc);
+		ceph_monc_got_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
+				  osdc->osdmap->epoch);
+	}
 	up_write(&osdc->lock);
 	wake_up_all(&osdc->client->auth_wq);
 	return;
@@ -5232,6 +5308,38 @@ void ceph_osdc_flush_completions(struct ceph_osd_client *osdc)
 }
 EXPORT_SYMBOL(ceph_osdc_flush_completions);
 
+/*
+ * Wait until the map is valid (see osdmap_invalid), i.e. until the full
+ * map that replaces an invalid one is installed.  For those who decide
+ * something from the map outside of a request: its pools and flags
+ * cannot be trusted before.
+ *
+ * Returns 0 if the map is valid, the abort error if requests are being
+ * aborted (see ceph_osdc_abort_requests()), -ETIMEDOUT or -ERESTARTSYS
+ * otherwise.  The map can turn invalid again right after.
+ */
+int ceph_osdc_wait_map_valid(struct ceph_osd_client *osdc,
+			     unsigned long timeout)
+{
+	long ret;
+	int err;
+
+	might_sleep();
+	ret = wait_event_interruptible_timeout(osdc->client->auth_wq,
+					       !READ_ONCE(osdc->osdmap_invalid) ||
+					       READ_ONCE(osdc->abort_err),
+					       ceph_timeout_jiffies(timeout));
+	if (ret < 0)
+		return ret;
+
+	if (!READ_ONCE(osdc->osdmap_invalid))
+		return 0;
+
+	err = READ_ONCE(osdc->abort_err);
+	return err ?: -ETIMEDOUT;
+}
+EXPORT_SYMBOL(ceph_osdc_wait_map_valid);
+
 void ceph_osdc_maybe_request_map(struct ceph_osd_client *osdc)
 {
 	down_read(&osdc->lock);

-- 
2.53.0


