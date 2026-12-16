Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=J5X91aEmZU2CbHlbnFST8xugJESCV9szqo2FuYQrLgOedIF/6+n+Vs6NtnA/jADFIR6q
	 fPyWxeQZT+CQ8xA9vUxW2+XCtvMCgH6WAHIRu21pUpiF9JiR6JKya/imB8xo1N31dvHpF
	 rKwe4NeUwftTHsLNmKDutcEs+I65Co5O6lmUe/loEBHwdadj9REOHAUo6c1lL/Telkdky
	 e5DfZxtUq/MMLncuoMZsw3IQLWxiPfWQUeIMtXrrE9IkjPing2xm19ZGyYmsT6Yd2AtHM
	 4RLvSwOtY2r3dDrDSwxXUHOYpUsnjV0ndoww/3ZvA9LEi7mr48eKekvnDSdSjy7ARcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
	b=NYU22jrpekqx3ZK5JH1tOuuZurtDFs5UZdqTcq+d2XaRrgUsl/BDNvHFy9pgj0ifmS/Z
	 2ZTjqRv9jXAsYvSvSXrCyXyErAZAT6FV5mGAdP9iy0klv74yBsaslSWeCnYy5/qcOISxq
	 /l4fefwI6qFY/3VLrN1GiilA07zxmay3DTc+w4Mu0wrq24bGNbudxRb2bp2kFYq747gGI
	 GAZj5LviXNrjy0RIAUKSf5CvhaIhLpNH7qvsdbquNYy4aIWj6fb75hj04pJDoGH27MrCO
	 F3HIzWAr8xeEAe1OGZGVf77c17VXqqORv+FVZJuRScNCNfTJIOYb2xSD3pQzQclm9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XkAbaXYi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29450606A32E
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29450606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XkAbaXYi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19700485e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441154; x=1798045954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
        b=XkAbaXYivhzJk8iErHl/FMeUgMpSl2yRlH26qEys23+zyKDMeIhyJEfXq+MJgYekao
         bDJvv7azipkDrkX5kKyv1qsH4V10DYgDpEt8yv6OgWoxRsTlH0VedSZpLvcGHnD7AM8P
         C+C/o8RliM04rIi1OIFS0ym3KP7DaY5mBrGFsjn1jptN9mmNvAyVXG7ps2jSwC+m39ev
         RQ6DQQ0TQT8iwyKKGqgkIaHu/AwDqBYhQCIJu+j1QfXUBg8uX4n1xcQlj+h6iVUV0u57
         TcDLCcvDnxB3g79TR7Zo6YYBGbYY06l16fMYzOuGV6GzfVr4Azg7lZajgCbN00qK7i6d
         y0mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441154; x=1798045954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFW//eOECyamIrPNAsPpBBtN+YvORlSchoLI7WxK8dc=;
        b=ipRwZlGL7NmmWffu/jXEkFwfsXLRGCGE9DJNML2C5MymOlVfEzkKlRIWztYoo0+Kq2
         Eqei5u0CKme1QBwdAW5VTqJ3s8NTqd+btoZekUl7YitcnDUITFefQSs7Y5eARj83m2vq
         OP7B+seTs3Bh1pWhfLj1s4ZTt+fZDHygshcDP0ITuAtgdAAtFy3QE4bLqIFw3d4nt0u7
         K48v0bIg2BJaIaIntiUOdxp66GcJ2ZCxErxHrKwL2ymZxnHyE9FOWLDniZmGsv3X3MCG
         9mu+uklO1um1vR6gldm1K+PzTJ6efQld7mlRqSZB/8rlO0IMZdPqPMtz+uMlTBmFBdt3
         ejTQ==
X-Forwarded-Encrypted: i=1; AL+hErHIZ6Tn0jmp+MIKjQI1OL7vymjjFaDr1tM7m5Qq8dzc9o3YMxcMctapUoFjHQF2atXT/FjqdQMpRAn3@vger.kernel.org
X-Gm-Message-State: AB4q+uF2oLN4PrvOmfyfMrxOJW0JG69I7WgRjo6YWo9tkdaDWDyfTViR
	w/RgyQm1LtP+DeDRGpfRJ+9msRvlVXSQ5Oy3Ptoe4vCsq/E+Ft6KOBWYDhBahFffHrY=
X-Gm-Gg: AZFdTZduxdVYvNLJcQxdRhbwmO+i0REKGhQb+mYQ3aQ2DTVoSr7LRzJW/vS9aFDQNzt
	Mv2/F5Goc07SHBuoZxO9d1+KZ1rHPDLI+9ig9bdek3hE/UVhZ2pcMOn1Dt/dzgLmH9B52UruiAj
	jo6r83Eqx0oKKiuwtVyDBjJSfrgzzXLmeYZ4UDuTbWH1i/2GstQ3owF3fFBIYbd3J2QB9TABP2/
	pMnzbggzinG+APukf/nzvdOF9Phzc9UCB8Ypcy0+RwSeMwFPb1uwWU9jS7o9t0Q+5VBKm6zwob7
	/FQNMSdCwG9rzyvxL130PT5wqAa9NUn03C2/1dqwAtRjBLkiWF+CvKbykERZaYO/2VPKl7/XVdi
	REz4yASAaUwW8ZV3ROWhpd9G/omWMEi/c6TQiuPhX2CVKLqcCLrJ37ejyWcxsiDfpsYXGCj/9LZ
	FPsAJQOp/KSSum6hvsKo8EPZLHI2u5dFlH9u0jEyDIy3rBCuv3wmV282Um21xQG05aPlvVV+QXz
	tWAXzcPMdMYfc6/W+s83VZeZdpeRLcwwj/vbBC05roZQ4hQLabcHvGGuexEQdZE+0twoz3Bqyvf
	cOyGvlkVVLphaupwJ6bht/jgb+13gmLJpLc4fEUofCl43LHPeQis8OQ2RDBpaSD+cudB3JRj9Mb
	A0JVj6muzdu+Se6NcwoOT+B0n88Lnc79peyrQoGf7w3XS1k5B31Zat230rU0xxpMYEe9uWHE=
X-Received: by 2002:a05:600c:e556:20b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd92d3a055mr47860935e9.28.1797441154534;
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v3 00/16] ceph: fix a split deadlock and the handling of corrupt snap messages
Date: Wed, 16 Dec 2026 18:12:08 +0100
Message-ID: <20261216171224.1546604-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

ceph_handle_snap() can deadlock against handle_reply() when a realm
split names an inode that is still I_NEW (last patch).  The other
patches validate snap messages more strictly, fence the client for
every kind of corrupt snap message, and fix the problems on the way
there: closing the sessions from the messenger worker could hang,
tearing them down raced with replies and close replies and left
requests waiting, and it freed snapid maps that were still in use.

Link to v1: https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/
Link to v2: https://lore.kernel.org/ceph-devel/20261214110600.3744103-1-max.kellermann@ionos.com/

v3:
- rebased onto ceph/testing; d43fcb0d6bac there already bounds the
  split lists, and f812377be58c discards an unfilled target inode in
  handle_reply()
- validate the split lists: now only skips them up front and fences
  the client for a SPLIT, too (new subject)
- new patch: don't unregister a closed session twice
- new patch: don't link the unsafe target of an unregistered request
- new patch: wake unmount when the last request is unregistered
- new patch: fail new inodes with iget_failed() if filling them fails
- new patch: fail the new inode if an async create cannot be submitted
- new patch: drop a reply if its session was torn down meanwhile
- new patch: fail the requests of sessions that are torn down
- new patch: don't wait for closing sessions when the client is fenced
- new patch: don't free snapid maps that are still in use
- new patch: fence the client if a snap message is cut short
- new patch: check the trace length of snap messages
- new patch: fence the client if a split realm cannot be created
- new patch: put the split realm if the snap trace is bad
- look up split inodes: wait for inodes that are still I_NEW and retry
  instead of skipping them, looking up again those whose instantiation
  failed; check the realm info before the lookups

v2:
- new patch: move the snap client fencing into a helper
- validate the split lists: fence the client on a bad count
- look up split inodes: look up missing inodes again under snap_rwsem;
  allocate the inode array with __GFP_NOFAIL

Max Kellermann (16):
  ceph: don't unregister a closed session twice
  ceph: don't link the unsafe target of an unregistered request
  ceph: wake unmount when the last request is unregistered
  ceph: fail new inodes with iget_failed() if filling them fails
  ceph: fail the new inode if an async create cannot be submitted
  ceph: drop a reply if its session was torn down meanwhile
  ceph: fail the requests of sessions that are torn down
  ceph: don't wait for closing sessions when the client is fenced
  ceph: don't free snapid maps that are still in use
  ceph: move the snap client fencing into a helper
  ceph: fence the client if a SPLIT has bad split lists
  ceph: fence the client if a snap message is cut short
  ceph: check the trace length of snap messages
  ceph: fence the client if a split realm cannot be created
  ceph: put the split realm if the snap trace is bad
  ceph: look up split inodes before taking snap_rwsem

 fs/ceph/file.c       |   8 +-
 fs/ceph/inode.c      |   6 +-
 fs/ceph/mds_client.c |  59 +++++++++---
 fs/ceph/snap.c       | 211 +++++++++++++++++++++++++++----------------
 4 files changed, 186 insertions(+), 98 deletions(-)

-- 
2.53.0

