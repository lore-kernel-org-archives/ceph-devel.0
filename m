Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950495;
	b=OAT2XNb4yZodZFKCmX8katK77NaQfShqH/xA2PQx14Cp0FAatPss+nk5xqQSWcqrDUjh
	 dO6ILIopPUDwCXr0tso8SQw5RpHRlLeNSzsn6nMlWLXaE4xRr4sSotdA+ZMm7s3cjr/VR
	 m7/o0eqjAyD4GhVg4vQ3NaUpAU4hRULqfCFxikvYS/Zx5FCvgcDrnK555fsvPxvYpeaiX
	 Q/i2GY8o8IFN5r+7ir+Gas7zdD6bO2oW4pMUyNTb0U9eZ2uJP7c53fZONE+ULo86J4bj6
	 355eKpVzTLHMQuMGRicUHJmGnDpBUUhDo7hAkBBw/omK/OHSo9cnzsXQX8O0U+VqTBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950495;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HxbgLxGHMJ6f3tPB5glW/4ma3gL0rDvfu60MLAO3YKI=;
	b=NwsIilKofBIGV/YSKIWFSvLSjEleBOuA6oX0zviKYQu6iCTBbq182HievdZwlByzisoM
	 Q6BeVsAncwakNhCDOeSLizMr5O/V2oE0C8etZ5ADpbhpGjzfdo6SYJBVUT9+RFB74iN/U
	 fdiaveZaFV6A6xQwYnwVSo0qXlldgDd0gWmRzGoGA0IP08v+hoUE6vbXJi9jdNi6NOBWU
	 +RLYbnZspKxZn+xtTxIkNKTZrTqjqTTHZM0ovG2BCsMhXWO2SRpU1okkH0ItX7EMB/4Ic
	 X4PrToCX2kcz7clcp0KxTJSPTP8iccbs/x3ZpTDn68mAvA1LAyeyvJNHBo7+meotScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9ua2YwK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCCF606A327;
	Fri, 11 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9ua2YwK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950495;
	b=fRjoth/D+BHpxde0JfIbWxBxF49Z7Hd8jyYS/9KV3TzCV1YngMqeaL1OfzLhQv/QwDYw
	 h2n2EA0ho/Zpv5zHb1PACnCQs53iENcNSeduKOTobm85ZEf13+0UUQpMaDL4RD87Xd2lE
	 DMjschViuvZ3fi42t/zxjURYgu11ScFCt5B+7KD/lYzem7O8u7FRV66tAEBsKopw8JqQ8
	 xfng0iyYOn650+PNTskHjGoiFzfJEmP5ENqJ1Z1mR/JtNjhVp0R2OQ+DX4CNxR91DjRTs
	 dsA+tFQrDyp7E19VDG/ViyyAli5nFnQYI2f7fEkTsNNWkLube9V3gupUi0fpB9p6vPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950495;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HxbgLxGHMJ6f3tPB5glW/4ma3gL0rDvfu60MLAO3YKI=;
	b=U78KzturwZzteQZ4DZZdEYR1ZLQmiBRAMbTRtZrDjdxxnq2uLhVNk5PBcxU/WATKSmBr
	 OqvFQ+/DFz40hAJ0eR1vQyMpdmQkothw9oywwKtzIWYpctVVtVH1fDN9268PguaYzyPaf
	 Jz+7PydacQAvc4Lf3cwEVRslH6wq2nMxahRUyeU1hMZqZsFr4lSey8R3zktomcoF+AhrF
	 SyKT9BqDGVBV3zZld/12cK4gzDMOAFpnXYIgnvVsOo29nTl6PeunFF/jQrYTgd4EU//41
	 1Zr7B+s8Y+Q/ROQQsPAWWKvZpIMeUfT3u3oERSmgBNp3fFmG4MlEBJpyM/efYWqYnsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30E031F0093B;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950495;
	bh=HxbgLxGHMJ6f3tPB5glW/4ma3gL0rDvfu60MLAO3YKI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=D9ua2YwKSvVCm/9mLBoHz6CLJ9Qp1XJG5ptM7SKJZPXGYXjODmRTnBkdFc8xXFv+9
	 kAVdcpmJ/gilpY6TIvfQ+4TWWPoAtPRnO7V3MQ1rnoon5WW+neCBexOQ2vTiGBk0so
	 eApqQDckVXFhp/vYbsu4SlOH6TWsSS8hOkBDs5lw1NJqfzRdZIxC6LDbdogssCnjmB
	 KYXwhe/PDEBPrA8n6VudbDZ79UuJS+eNfCyTKJ9AgOWAtqNsaurVCFILSAkHNrk1QE
	 8fULfkt5Bp6KNgRK/OVg8jRp1M/G/08aMrE2ncp4YRMZiVja5v+ATrYS2pMLEntrDA
	 DRs9GzXzjJf7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87D38523D9;
	Fri, 11 Dec 2026 00:54:53 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v10 0/6] ceph: reduce mdsc->mutex contention in the cephfs
 kclient
Date: Fri, 11 Dec 2026 01:54:48 +0100
Message-Id: <20261211-ceph-mdsc-mutex-optimization-v10-0-ce044bae2619@clyso.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzWrDMAwA4FcpPs/D8m+8095j7OAfZfVYmhCno
 V3pu8/pYA3pwbsIJKRPAl1IxjFhJi+7CxlxTjn1h5IAe9qRsHeHD6QplgLhjGtmQNCAw552MQf
 aHSc80X6YUpe+3VQmqUEjndfeh8aTQgwjtul089/ef/N89J8YpsVcOvYpT/14vh0ww9L3z1UzU
 EatQ+UCCBWEfA1f59w/h74jy6qZrzFVwfiCMWzAG64Nf8DEHWsAKpgoWGQCAKQE2z5gco3xCiY
 L1gYnvJGat/YBU2usqWCqYCYKoZxwEJnfYnqFcVvBdMGk1lboEHy0cYuZPwyAswpmCuYkIhqGj
 IlmizVrTFewpmDKe86txbagW8zesRIqmF0eYAxYb4JslVlj1+v1ByIkJ/ZDAwAA
X-Change-ID: 20260713-ceph-mdsc-mutex-optimization-7e74ab6bbc8b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796950491; l=4231;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=nvJQCutMCIYWvmnaTCQ/QCAmZhzFS/ZFI262zTfjTM4=;
 b=zMrY0bf9HzEFXN8RyiNm6CWY/qtJVb0eK9IRWBoxkp4bTLiuG7qDTbhF7k7oVGK31/gD00Au9
 R4+gT+7/T4kA6Vr/fdE3NhTHpK3Upnn/rTBkNcDmiu9zVsSyXp/CHS8
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

This series cuts mdsc->mutex hold times on the request-submit and
reply-handling paths from hundreds to tens of microseconds, mainly by
building MDS request messages without the mutex.

  1. Remove the unused r_sent_on_mseq.
  2. Drop the async unlink inode reference when the request is never
     submitted.
  3. Access oldest_tid with READ_ONCE()/WRITE_ONCE().
  4. Replace the request_tree rbtree with an xarray.
  5. Publish an attempt only where it is queued on the connection,
     under mdsc->mutex.
  6. Build the request message without mdsc->mutex: the dispatch owner
     (CEPH_MDS_R_DISPATCHING) builds it unlocked and queues it only if
     the request still owns that attempt.

Older bugs in the same code, which the stress runs for this series
hit with and without it, are fixed in a separate series.

Concurrent readdir + stat on a 5000-file directory (32 threads),
bpftrace:

                 before         after
  __do_request   354-2327 us    10-68 us    (34x)
  handle_reply   51-416 us     10-32 us    (13x)
  submit_request 89-211 us     10-41 us    (5x)

test_i_caps (aggregate cache test):

  | Test                | Before   | After    | Improvement |
  |---------------------|----------|----------|-------------|
  | stat storm ST       | 692k/s   | 1,420k/s | +105% (2.1x)|
  | stat storm MT       | 722k/s   | 1,373k/s | +90%  (1.9x)|
  | open/close          | 403k/s   | 524k/s   | +30%        |
  | stat hot (cache)    | 353k/s   | 540k/s   | +53%        |
  | readdir             | 877/s    | 832/s    | ~0%         |
  | Total time          | 195s     | 121s     | -38%  (1.6x)|

Testing: vstart clusters with 2-3 active MDSs, MDS failovers, manual
session resets, SIGKILLed waiters, flock interrupts and fsstress, on
PROVE_LOCKING + DEBUG_LIST and KASAN kernels, with delays injected
into the unlocked build and injected replay build failures: no
lockdep, list, refcount or KASAN reports from this series.  Test code:
https://tracker.ceph.com/issues/80086
https://tracker.ceph.com/issues/80084

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v10:
- New patches 1 and 2 (Alex).
- Drop "add wait_list_lock for wait-list serialization": every user
  already held mdsc->mutex.
- New patch 5: oldest_client_tid and the SETFILELOCK wait flag are
  written where the attempt is queued (Alex).
- Patches 4 and 5 of v9 are combined into patch 6 (Alex); it now
  queues an attempt only if it is still admissible, keeps the original
  message for replays of unsafe requests, and makes syncfs, fsync and
  ceph_mdsc_wait_request() wait for the dispatch owner.
- patch 6: an attempt built while a reconnect started is not queued;
  the request waits on s_waiting until the session is open, with the
  rank hint it had, and is woken also when the CLIENT_RECONNECT
  cannot be built; a replay whose build fails is resent once the
  session is open; an async create or unlink returns -EJUKEBOX only on
  its submitter's first dispatch, and a later dispatch waits for the
  session; a forwarded async create whose old session was closed has
  no auth cap left to move.
- Link to v9: https://patch.msgid.link/20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com

---
Xiubo Li (6):
      ceph: remove the unused r_sent_on_mseq
      ceph: drop the async unlink inode reference if the request is not submitted
      ceph: use READ_ONCE/WRITE_ONCE for oldest_tid
      ceph: replace the request_tree rbtree with an xarray keyed by r_tid
      ceph: publish a request attempt when it is queued on the connection
      ceph: build MDS request messages without mdsc->mutex

 fs/ceph/Kconfig      |    1 +
 fs/ceph/caps.c       |   20 +-
 fs/ceph/debugfs.c    |    6 +-
 fs/ceph/dir.c        |   11 +
 fs/ceph/locks.c      |   11 +-
 fs/ceph/mds_client.c | 1191 ++++++++++++++++++++++++++++++++++++++++++--------
 fs/ceph/mds_client.h |   80 +++-
 fs/ceph/super.h      |    2 -
 8 files changed, 1111 insertions(+), 211 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20260713-ceph-mdsc-mutex-optimization-7e74ab6bbc8b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


