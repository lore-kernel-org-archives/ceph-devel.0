Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569194;
	b=tsknTAQEM0D3JczAEHCRM5QDjnRs2hB2FOC4QyUQkQ25Q2e1NnB9+ysNGvxgFCYlmEe1
	 Dn7WmGBwuqu+XCi9BVDmqho6a8H2pVZIziTkJB1gZv55G1fYL8RMTRfJ7zXkkw6IkOGav
	 9i+5GuxfS26Rgpg0AnBCU/13pv2mMmvRmwuh0uDDs0lHtzHFCpmq12thc0pWpm2SXT+/e
	 FMz2d/3ozNr7Cg1G6W2RvhOJ1W4lbBiNjE9vsB/A2ETNx2WYoftpff8d+7x/Ob0hur8Lh
	 gc0yK7zO8q13A/MsGFXU7ViKdYgZEAdz2hkXAal6bPcsIqI9WcYiB4jkX1I5Ji7LeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
	b=2rrj0+mxGuTpnxLh0xK8s4oGiOLBtscGnTvfvITncG8RBsxOvxtZLwIPNlTUGlgvC3c2
	 X4ZMUoFLK7NFzmWkq/7RfaB4dg7gw/sOS0Kl0cCSK/bHv9UoEqQpIhwyQ3YQsY8eLo7nF
	 0DXx2BC+XLdwDYy7G7IE9tHinHlq5EnbhiQ+oMPOlIceIXey5ZJkgU07twwJgstqXXpWg
	 kX0Yg7dEOrvHOkz5XAvg51FVUBtu6QOwFISLj3m6sflxXGGVIsnSqRMuoxCbDQTp+jsUe
	 vWNWgnkH9O1rdhsI2tl5GAXrjq3in05o7gui08Y0dH/GcXcGzkXZV01mPGz9cqTj4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7QCBgd6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E90606A335
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 18:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7QCBgd6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3939765f8f.2
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569192; x=1799173992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
        b=B7QCBgd6NXZOJMlCz4YpbEq3wCxExKLzVkf/UcYhklSQN3HWSjsIqasZI22mzvoSkj
         tw6ogdAM1BeQQADV91e7p2gfKyM8uQSL+UoIiGzR/YZTi9Q2Yb2GO4hxGNNn4oW6d6o+
         qoNobXiDZUlq4tvK+gZZrWgI9MSfM3BOoCOSknUcSXV58UBPt/Gi8/IDBVLKv09yRggt
         OSCR563w/QXRn50sioDoyBgLKJMKrZP9bEwbjk6sB6QueIIJaJwKBPtRt3YsBibqNP1m
         Xw+z++OIBU6gd7czI6pdtlDLQypoo6sBudORg7wwFmR+6r1MFWpiL7s765G8PRvZSG/D
         GDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569192; x=1799173992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vycQwhg9zbf4m8MxTsO8Gz4TtkLkfc2BGI4u+EeprBA=;
        b=J+HfyYUzNdFaaEclDKVtQUlN9hwtZ1+4/nl3ZH6hveD2/1eupr/vN2sy+3k/SLAYlu
         go163IavHvaQHJe4vOhhKCVed88Eb7NQrctsDCER4cmlB5pbTEsFQkSuY+lIm0wiAMHj
         BHY/gPvASvw9/adft7WrtmphFCpObzBRvMtNO6IYCtb88xsAgdFB1RjeoqOpOjkFUZ4s
         BQoDeKCZZT2i22MSDJF4SAq0Edsnhm5ecBOgSH9tPvotucipy+gkh14BTk03tKneu4ii
         LrcOC4GXSQyLFR0awl8YSIvF1scub9ztyvSDNfEuDmg2nO61VBFL43FkkXOYR+4cA837
         LT1g==
X-Gm-Message-State: AB4q+uHpMO+04s/Xg3Qa0TiaBDIN83oRQvvmdRW1xEXJeG3LhviIhHdp
	iiyGf7hvv6x/CjLm1LEZzGcUV9xqLcVjc7jhj+ZQGfYmS+unYM/lUiuT
X-Gm-Gg: AZFdTZdPzDJf/48Q0G7MvurmWA6d+VeJjQ+iWtVhIInRw/1cu9UwiaXYRyTIxo+ZYPw
	9OX5I0rx5zc8VXOtseDwRQnNkxDQzDuR4sGQKUSZOVGP5Tc4A804+h31TBvHed3ewgZ7p2iT/fj
	MSJa+++61hDZ9dj/KJCJVCaDEmc6UsqcOxVB4hzHnakoXkPwheuNk/2WSq48lqDUcdp435hbCJw
	3CobXLgxeDZ4W179IsQ7KVdXx3lDxbSFb/a6YO4tsMNpa1qf77Lx4GryfBf+pZCrWa2KRTK/iM7
	DlC6YEJjBnXczMrCCw+nrdlJAlsRalz32pl8MLlD+xI6E9tZ9rdL+eugtZDbFbrYURgWMD0tHlO
	Lf3hi+jbUQRdwV6BYvjyvxDYVOb04H+QPLGulqnVPtmZDWHhN1jnlpbdtAuFo5ZX0TMSRFO1XGZ
	e0A5CFM4rmNXQMUm95DwrOyrj5Lq+ouwqFmtPIfZ1eydcudI5yQ9BCf4YhZXM+YFV6m5w0Focwu
	Kq8EAFPhR7ivSqA3/MP4tqyNfNLaquvcD0rbixf7kmtUSmqUNXEfYxvMricZ8PqaAILACU4Kp/I
	RMFOH1Sf/4OFS9w96q5cSnz6zbpRd0j8FnX0l773XN4OiMI=
X-Received: by 2002:a05:6000:386:b0:4f1:3775:15ec with SMTP id ffacd0b85a97d-4f1377518f6mr37567789f8f.50.1798569192116;
        Tue, 29 Dec 2026 10:33:12 -0800 (PST)
Received: from zambezi ([2a02:8308:b10e:9400:faf:460b:2f23:8f6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm68009431f8f.17.2026.12.29.10.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:33:11 -0800 (PST)
From: Ilya Dryomov <idryomov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Ceph updates for 7.5-rc1
Date: Tue, 29 Dec 2026 19:32:48 +0100
Message-ID: <20261229183305.3129770-1-idryomov@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://github.com/ceph/ceph-client.git tags/ceph-for-7.5-rc1

for you to fetch changes up to 1dfc5a077331b269f0299a129da5cf0ad3b09793:

  ceph: keep the snapdir component when building a path from a disconnected snapdir (2026-12-23 09:23:28 +0100)

----------------------------------------------------------------
A large pile of fixes all across the board, with most falling into the
harden against malformed input and/or things a valid Ceph monitor, OSD
or MDS server would never do category.  Outside of that, there are good
improvements in the performance department: Max eliminated a historic
lock contention point in the messenger and Xiubo continued his work on
LAZYIO mode and various IO500 scenarios, increasing read bandwidth by
up to 4-5x and write bandwidth by up to 2-3x in some cases.  Alex has
contributed a comprehensive series to address edge cases in the message
revocation area.

----------------------------------------------------------------
Aditya Merchant (1):
      libceph: use alloc_page() for ceph_pagelist pages

Alejandro Pacheco (1):
      libceph: validate CRUSH tree bucket node counts

Alex Ainscow (7):
      libceph: free the encrypted tail of a message revoked on msgr2 secure
      libceph: count each piece of a sparse read extent once on msgr2
      libceph: don't carry a sparse read's chunk into the next message on msgr1
      libceph: skip only the rest of a revoked message on msgr1
      libceph: don't receive a reply that was revoked as it was handed over
      libceph: reset the sparse read state when a reply starts
      libceph: revoke a request's reply before unlinking it

Andrew Morton (1):
      ceph: preserve data writeback errors in fsync()

Daehyeon Ko (1):
      libceph: validate CRUSH bucket references before use

Dairui Zhang (1):
      libceph: bound sparse-read consumption to received data in secure mode

Daolong Zhang (1):
      ceph: fix inode and i_filelock_ref leak on file lock rollback

Dhiraj Mishra (1):
      libceph, ceph: reject oversized mon and MDS data segments

In-Ho Yi (1):
      ceph: drop local lock records on unlock when the inode is shut down

James Burton (1):
      libceph: validate AES padding and challenge length

James Sawyer (1):
      ceph: bound the split lists in a snap message before skipping them

Max Kellermann (6):
      ceph: make field `i_truncate_pagecache_size` optional
      ceph: reorder fields to eliminate padding holes
      ceph: remove i_truncate_mutex, use i_fragtree_mutex for both
      libceph: add lockdep assertions to messenger
      libceph: add separate lock for con->out_{queue,sent} and con->state
      ceph: fix d_lock leak in debugfs mdsc_show()

NeilBrown (2):
      ceph: Use d_alloc_trylock() in ceph_readdir_prepopulate()
      ceph: Don't d_drop() before d_splice_alias()

Praneeth Balasubramanian (1):
      ceph: Hold s_mutex while waking up session caps in check_new_map()

Raphael Zimmer (3):
      libceph: Fix out-of-bounds writes with oversized monitor reply messages
      libceph: Only allocate new front segment for oversized reply messages
      rbd: Fail rbd read request on overlarge result codes

Shirong Zhao (1):
      ceph: validate xattr blob presence in cap messages

Sun Yuechi (1):
      ceph: reconnect on peer reset even if the mdsmap says the MDS is active

Thorsten Blum (1):
      libceph: Annotate crush_rule::steps with __counted_by()

Wentao Liang (1):
      ceph: drop the mds request if the inline read getattr fails

Xiubo Li (27):
      ceph: read ahead along the stride of strided record reads
      ceph: report the requested length in the netfs read metrics
      ceph: drop the unused subvolume metrics debug counters
      ceph: flush the OSD completions before destroying the mds client
      ceph: accumulate subvolume metrics per CPU
      ceph: invalidate a revoked cache even while its cap is stale
      ceph: do not ask for LAZYIO for a lazy reader that holds CACHE
      ceph: write back only the dirty bytes of a lazy I/O write
      ceph: ask for LAZYIO only once the MDS turns CACHE or BUFFER down
      ceph: keep LAZYIO with the read caps of a closed file
      ceph: flush the caps ceph_write_inode() queues from the delayed work
      ceph: write back a cap snap's dirty pages as soon as it is finished
      ceph: count a dirty folio out wherever it stops being dirty
      ceph: drop the dirty folios that a shut down mount cannot write back
      ceph: hand the lookup lock of an in-lookup dentry over to the reply
      ceph: don't read a folio in for a partial lazy I/O write
      ceph: do not hold a LAZYIO revoke for pages that CACHE covers
      ceph: ignore a cap IMPORT peer that names the importing MDS
      ceph: reject MDS dentry names longer than NAME_MAX
      ceph: do not round random read misses out to the stripe unit
      libceph: re-target OSD requests on PG merges
      ceph: only check the caps of a clean file early after its last close
      ceph: remove a closed session's caps before unregistering it
      ceph: hold the session reference until its last use in check_new_map()
      ceph: continue a retried netfs read from where it stopped
      ceph: return the existing snapdir alias from lookup and atomic_open
      ceph: keep the snapdir component when building a path from a disconnected snapdir

Yiming Zhu (2):
      libceph: check ac->ops against NULL in ceph_build_auth()
      libceph: don't finish hunting on auth failure in handle_auth_reply()

Yucan Sun (1):
      libceph: refresh middle buffers for incoming messages

Ziheng Wei (1):
      ceph: fix xattr leak on decode error in __build_xattrs()

Zijie Zhao (1):
      rbd: validate striping parameters read from the image header

Zong Cao (5):
      ceph: reject mismatched parent dir and unlock new reply dir inodes
      ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
      ceph: match extra reply parser to request op and avoid dir_entries BUG_ON
      ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates
      libceph: validate auth protocol before teardown and guard ac->ops

zhangdaolong (4):
      ceph: drop stale dentry when ceph_unlink() gets -ENOENT
      ceph: revalidate dentries under snapdir to drop stale snapshots
      ceph: fix slab-use-after-free of capsnap in ceph_put_wrbuffer_cap_refs()
      libceph: fix 32-bit object_base overflow in ceph_osdc_new_request()

 drivers/block/rbd.c             |  15 +-
 fs/ceph/addr.c                  | 747 ++++++++++++++++++++++++++++++++++++----
 fs/ceph/caps.c                  | 305 ++++++++++++++--
 fs/ceph/debugfs.c               |  10 +
 fs/ceph/dir.c                   |  84 ++++-
 fs/ceph/file.c                  |  48 ++-
 fs/ceph/inode.c                 | 118 +++++--
 fs/ceph/locks.c                 |  21 +-
 fs/ceph/mds_client.c            | 323 ++++++++++++-----
 fs/ceph/mds_client.h            |   1 +
 fs/ceph/snap.c                  |  32 +-
 fs/ceph/subvolume_metrics.c     | 275 ++++++++++-----
 fs/ceph/subvolume_metrics.h     |  26 +-
 fs/ceph/super.c                 |   8 +
 fs/ceph/super.h                 |  61 +++-
 fs/ceph/xattr.c                 |   5 +-
 include/linux/ceph/messenger.h  |  19 +-
 include/linux/ceph/osd_client.h |   1 +
 include/linux/ceph/osdmap.h     |   4 +
 include/linux/crush/crush.h     |   2 +-
 net/ceph/auth.c                 |  25 +-
 net/ceph/auth_x.c               |  10 +
 net/ceph/crush/mapper.c         |  55 ++-
 net/ceph/crypto.c               |   9 +-
 net/ceph/messenger.c            | 128 ++++++-
 net/ceph/messenger_v1.c         | 127 ++++++-
 net/ceph/messenger_v2.c         | 221 +++++++++++-
 net/ceph/mon_client.c           |  81 ++++-
 net/ceph/osd_client.c           |  91 +++--
 net/ceph/osdmap.c               |  33 ++
 net/ceph/pagelist.c             |   5 +-
 31 files changed, 2448 insertions(+), 442 deletions(-)
