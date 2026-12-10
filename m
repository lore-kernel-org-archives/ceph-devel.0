Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887652;
	b=4wD7OZOviuXEkm+1LEyEO+5uTOTmVjt8HH1dCPn6Mo0UynSeACpwtqVdc6sT1he+kAKV
	 3fFhzfi/j3aA4I8HhWjXPSkv5Ga7eDOtDfZzNPlOgQXxTAFzZOpAg0+TWkfPTjbE6SfJL
	 xKae/e5f6++XB0XPlCqXV9yMLUtsj6LWOxMDCfpwOZ1OeHlzNPDatB1Q4/FPsyfaFXeAi
	 9W/tXEhVOrBA0xLMs5WMclxM7x4BaNSukBZkcP2sPb20SKBvZhalFSEWMcj296zCPM+6z
	 lJVxhzPm6rzmlpNwwCllijqN8s5A/hFzNQnghpS8eGDRrWSawuCq18QZbUQysxYNsWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887652;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TBFpwjWFoKRz+TTzAN4qpy+a/tJCnN0jpHQ6lCyJgZw=;
	b=hJwxcxKLtm/ZF7NCIg+LMNV08/mMqv7WSyksmxHuL8Y3ByRo5b8EBULhYx+GoIPb7X1Q
	 NwtrESP7/d14Z9BWi5+0GvCJwVsKws+I0iaIN4VoZhgtKCHIm1X6yGg5tmjirva274EBw
	 /AweW67eh8jVM7XDNx5SrUbxoDI7w+Nh62wgb6635eOkGrfEoYDq3A4554o/4kN0u3g3J
	 O/npCmHZsbkWD0pFfa+ORxBbPz/3KEpP/8ne+E6jBeqTvcKaMn56bY84fIJbrFd1W/yzX
	 cGFhd1DCc9H0xrgI83bX3nrNHjX+8pgQFssqV66P7u1IP6MsN+Ga9xRnbDLbGakohaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T3Yo/BQ7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199D2606A327;
	Thu, 10 Dec 2026 07:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3Yo/BQ7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887651;
	b=HlGl3zJ/mz7cITRDQLX8nxh/dEufAu6T8vZo7zdfWSEDrQtsddw1RjARkdxOhO0846wl
	 s7cgI+Ud8GobKjYPjCNRCdX3yW3xNjVkps8Gvqs3KP6qlQArW0LpzXp3VRcZ8td9lPyhx
	 2oJvAwdOGKF6pXfPBU9gvN3LiYyNQCY7wyUP7sMEZkI2ophLAQR5+8rKrGDUOLVmlyQiZ
	 oq8u3/+PSa/C1LYTSkdvZP1f6x577qKtR1Xp3MYkLfrhV61ijeJzLsGG5GJJULKLxYks4
	 q3l+d4qfhX4sGbI1x8s86q2UxUQBhukxsvx840tXNrpdRkkyYbQ/ZhaTwzrKZUyEVTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887651;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TBFpwjWFoKRz+TTzAN4qpy+a/tJCnN0jpHQ6lCyJgZw=;
	b=u2c7/aRO+/RSomTGO02DbMv6P5pfhMM7K2TtAOVTlkgcN5MHa+B1jU0b4rGTTyzZp4GM
	 IpqPwXbdB4AR1IB4PX4uE1h8/vT/4suptGf3g8/gzyyhwdGDEGcLuUFN75vhZpcv9Ewvd
	 nZ8aKabr28f7aD5oQvgKJFh4CuUsrpsmHRf620pd082ousj50z7oPqBMveuGBOYpY5/Tk
	 alYPphaorWAZCT6TXv5QvfdLozOFyQScVnWu9PCdGNzOGw1Aw0Wi6Dy6qdLXiN+pffIeJ
	 4oULtDza2uwMhi/H8Ds/p0qfEn3JQkjtN2tusNNW+Xy3E1n8fS+fBV8jcRUuiu0E3iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 383B31F0092B;
	Thu, 10 Dec 2026 07:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887651;
	bh=TBFpwjWFoKRz+TTzAN4qpy+a/tJCnN0jpHQ6lCyJgZw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T3Yo/BQ75lXADSCl9NI9PsT78ORbRNFX8/UfFu3PJc8KBzCrmYELGTM8Iaes7bJGr
	 QovSg6Inh1FXdsfgqE0F8RYOoRnS/WQxiPjTfWLDLwwKq21bIsPV1L/FBUwol8Jzd4
	 OFT2HulWd0DumFugF5pVzieVhLaDDGC3PQKLY8UTXGBkuqV8629ij7YzXOO1D5RCEI
	 3LXpBiXymlIrH4gXle9dXBltg0WqG5D8tLAW3t7BagMyUKtaHPviUDouiV7N0CA1le
	 I3QSMxbrFB3Sv6iOrD6sNWacHcNUR63BgzDs2cKyY5fPRjPoW3kFp/nCCY05wdCO2c
	 x158ud9SELqDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F08351E50;
	Thu, 10 Dec 2026 07:27:30 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v3 0/3] ceph: don't let a mapped write overwrite other
 clients' writes
Date: Thu, 10 Dec 2026 08:27:25 +0100
Message-Id: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNyw6CMBQFf4V0bQ1tebryP4yL9nKRGqGkxSoh/
 LstbtgYl5OcM7MQh1ajI6dkIRa9dtoMAcQhIdDJ4YZUN4EJT3nBeJpRwLGjfS9HOhhqPNqX1RN
 SlSnVNgx5A0DCebTY6vcmvly/7J7qjjBFW1x02k3GzlvZs7j7G/GMplRwUVS1ErXk9RkeszNHM
 D2JEc/3mvynhgcN5CWWlVJMNmyvWdf1A6i64cQVAQAA
X-Change-ID: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887648; l=4933;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=d5nMvb6Nn0rf7pQEiEjdKjJgK/yohcwSJ8HxNSl2fXM=;
 b=dtTJGNFaYd4alYJYZ4yXedxM2o8zRqc2tiXzQLf1zGk3mJ/yDlFD+Ryo+YvXuFNMqtYmP29ah
 bixfXInZ531DT7iZM/M/T92ibTt0S8M68/PO95RQJYP3ZMFydu3nd79
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Alex pointed out in his review of "ceph: only check the caps of a clean
file early after its last close" that a MAP_SHARED store on a client
holding Fw but neither Fb nor Fc (the file in MIX) dirties the whole
folio, so its writeback can overwrite a write another client has
completed.  This happens without that patch as well; this series fixes
it.

Patch 1 fixes writepages going past wbc->nr_to_write, which the per
object writeback of patch 3 made visible.  Patch 2 adds the CMPEXT OSD
op to libceph.  Patch 3 keeps a copy of a folio dirtied that way, and
writes back only the bytes this client changed: as WRITE ops of just
the changed ranges when they are few, or else as whole runs of folios
behind a CMPEXT of the copy, which falls back to the changed ranges
when another client wrote there meanwhile.

Testing, on a vstart cluster with three kernel mounts of one fs (A, B
and C), on KASAN + lockdep and release kernels, no splats:
- B stores through a shared mapping while C pwrite()s disjoint bytes of
  the same pages: before, C's bytes were lost; now none are.
- B and C store through shared mappings and A pwrite()s, each into its
  own 64-byte stripes, for 30s: every byte is its owner's last write.
- After B's own writeback, B's mapping shows what C wrote afterwards,
  and B's next store does not undo it.
- fsx with a second client holding the file open for writing.
- Fault injection: busy folios, allocation failures, refused and lost
  compares, a page pinned by O_DIRECT during writeback.

Only a client storing through a mapping while the file is in MIX pays
for it.

Link to the patch Alex reviewed: https://patch.msgid.link/20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v3:
- New patch 1: stop writepages once nr_to_write is used up, which
  ceph_process_folio_batch() broke; with per-object writeback one
  flusher call otherwise wrote a whole 64 MiB mapping.
- Patch 3, from Alex's review:
  - a folio busy while kept folios are gathered is waited for after
    those are sent, not skipped, so fdatasync() no longer returns with
    it dirty;
  - -ENOMEM (and -ERESTARTSYS) of the kept folios' writeback, which
    redirties them, is returned from ->writepages, so a WB_SYNC_ALL
    writeback retries them;
  - clear ->base of a lazy I/O dirty range;
  - a kept folio written back on its own is dropped from the page cache
    without Fc too, and a write fault that wrote back a folio of an older
    snap context faults the current data in again.
- Patch 3: zero the kept copy where a punched hole or a truncate zeroes
  the folio, or those zeros went over another client's later write.
- Patch 3: take what a request wrote into the copy, so a folio whose
  changes are all out is done even if another request failed, and a
  retry resends only what is not out.
- Patch 3: a page pinned by GUP (O_DIRECT read into the mapping) may be
  written without the folio lock: the copy takes only what was sent,
  and such a folio stays dirty with its copy until it is unpinned;
  before, the DMA'd bytes were lost, or the folio went out whole.
- Patch 3: gather kept folios across folio batches and objects (up to
  4 MiB), the requests of all objects in flight at once: v2 wrote a
  large mapping back about 20 times slower than without the patch, and
  random stores over 64 objects are now 2.5 times faster than with one
  object per round trip.
- Patch 3: charge the kept copies to the memory cgroup.
- Patch 3: a -ENOMEM in the write fault is VM_FAULT_OOM, not SIGBUS.
- Link to v2: https://patch.msgid.link/20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com

Changes in v2:
- Patch 2: move the diff run arrays of ceph_write_kept() off the stack,
  into a scratch buffer embedded in the heap-allocated merge batch (or
  allocated for a lone folio), fixing a -Wframe-larger-than warning on
  32-bit arm (1456 -> 568 bytes with KASAN), reported by the kernel test
  robot: https://lore.kernel.org/oe-kbuild-all/20261204215859.a5U1Zloy-lkp@intel.com/
- Link to v1: https://patch.msgid.link/20261204-ceph-mmap-no-overwrite-v1-0-323689b39a29@clyso.com

---
Xiubo Li (3):
      ceph: stop writepages once nr_to_write is used up again
      libceph: add the CMPEXT OSD op
      ceph: don't let a mapped write overwrite other clients' writes

 fs/ceph/addr.c             | 1128 +++++++++++++++++++++++++++++++++++++++++---
 fs/ceph/file.c             |    1 +
 fs/ceph/inode.c            |    1 +
 fs/ceph/super.h            |    2 +
 include/linux/ceph/rados.h |    1 +
 net/ceph/osd_client.c      |   10 +-
 6 files changed, 1088 insertions(+), 55 deletions(-)
---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261204-ceph-mmap-no-overwrite-b4bbfd1e2dcc

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


