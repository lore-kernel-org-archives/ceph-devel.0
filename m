Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838300;
	b=OTCjVrVG05LiyMa0KsVyxTPyMvxZeapWiLJwn4l1f+Nh47i+Ib4nHswYk0nvh72LBVU1
	 XXGF1MedvAeSF3Zkqf1ZBkU+Ld4sGyF6bYAbJj2EouDgIsmkCc+0Bif9Xzzk2ulOs5pB4
	 4FbLWDLobvpNrnWcqAPzL91+fdAUOIjm83ZlFnUjKx93PJY2oWcUYmeBPuEScw6VBVCCj
	 SLXFHBdrrTXNHBZA6hwLbj27ST4H7KLPNpB4kUPYZAAu0iv6uIH977gOsz14beimJOmjs
	 13zfWgZxqPNZdUco8sRJYnQxYclpDvoSH8NJvw9/OT+nAdu+p9lbLxZ2SQSjgPDQMYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838300;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nFiimQC28G00WcCu3k1xZrUgeMFYbfCUmMyUhfTQOhs=;
	b=pzss3ijVAfWXKQ9PiE6wR0yc5EKLlBhWtXOH6tehCv/A9yLv7E1tNdyzsYcHfx0w4r46
	 cHH6HuljVolxdmdf4jQw61/6jNRACmPgQ32R46UhSDYbw5TV6qwU/5v8dRy59ubYohwzB
	 Sx/kCffBIghQhYBHX2ZKV0sn06/CLwHubVnTns6IY6UFQuvoz3y6X1l17L/DuJlHhftVV
	 1Uj/VHuEwngIrVckd05x8lzU0+AeXmo1p9Y4H5gRL/EEtYx9zC1cZaf3gwLQebwr8HuMQ
	 FM3dPI1aNmL9mlDZy4TDUjvwydC+hoVZ8kkxKQAcmCLBuwXbIVXk+ezLSaoysJXZn/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ni8UIQY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E6D606A333;
	Mon, 21 Dec 2026 07:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni8UIQY/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838299;
	b=qc+uA/z4LfrgHUeMREbRH9FphQl5pEGDzzcXT2kf+9uK2jFgsqLdyHbnCE51qyOSt2PO
	 29UhX5bFLmWrGhHZv62yvVVAT8p4wVcNogAHbyA18/a9e6N0kKVnLTFJYmEdhi3ULV149
	 bq6gFch8CVD98FSSDjiejEYURI7vQXvWCeFnztGEnpQUMSCzO+BN9jQv5DYjD8ZYHoGHj
	 5Ad3tuftNPoieYlhgehzn8HUYFhmG+mSE159JSkaVo1AqHV7RL7sAOVt3ZldG1++2oosW
	 zAU1tRNO7RKMjZggPZgap1raxZoXeVMS4HjqnErGZ9uDAbg+KkOiDWp3E+8J4jSevNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838299;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nFiimQC28G00WcCu3k1xZrUgeMFYbfCUmMyUhfTQOhs=;
	b=rleQNAw+OgljXO6RsGoBcmc5XsvOGT0xddOzJfIqwMSDwgpT6GX98J4DeWDKujrJIn5N
	 Ha6VpNuWXBa8BOgTs4ZFAkgmW7NVtGdNJEUQMGXoZGZS7JNVcJaSku5PmV/34hptBaBdu
	 2SaBoEQyot0DYRGgbNERqFQx1D9bJaFpATIahvmIfE0VBeW3OznXpvIeXa8zoMklzBaug
	 +5XxJbtQyuW9rrTbAmrk5ROifkwioi26jg9ySRa/s+rJaxk7NBeVqP2PbKluGhMrVZahT
	 NSaAhVndadoXU4q3+NR6jUVEKDbNljkY729sSEbD/JosyVQ1ysrZL+jD1nU6y7DpznA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 380D51F000D9;
	Mon, 21 Dec 2026 07:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838299;
	bh=nFiimQC28G00WcCu3k1xZrUgeMFYbfCUmMyUhfTQOhs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ni8UIQY/AiEkx79TGaU8Z6e//BIFZ1Iq4zGMQ6Qpm1Cg/i7Ee7s/WoqZodhYYaKFq
	 +JRw67op33n4ebrQ2spO2x9vFEbmDd4wHjpn/I8IoZXeH6FjjwQC6wV1ATssZs/+Un
	 qBqQ3kDuJELN8t8kbnLgRaZO8Ot9Y+p19jDYOnZBtjLS07fb7dBhY33gP4rykzuVUY
	 z+4Wq61XBfZCIiZx6kvrPfSCLnyJHtu7iAo4JDXYuVWFI4uwoKb7fEJfi1FFOjva4l
	 oCqzxNPT16debOvig1N3B2WiIRHhQyZtXSiKxVEA5UIeCF2X0x4ozTl8yR1fwaLd0O
	 tSsCUcyXRdwNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ADFCC56001;
	Mon, 21 Dec 2026 07:31:38 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v4 0/9] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
Date: Mon, 21 Dec 2026 08:31:12 +0100
Message-Id: <20261221-ceph-mdsmap-dispatch-stall-v4-0-6c17ad3aa2de@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NQW6DMBCF4atEXncqz0ChZJV7RFnY43FxBQExB
 CWKuHsh3aAsoix/6el7d6MyJFGz393NIFPS1J2XyD92hmt3/hFIYWlDlgok+w0sfQ1t0Nb1EJL
 2buQadHRNA6XkUdh/FRV5swD9IDFdH/jx9N968b/C4yquizrp2A23x/uE6+6towkBwRFGz9EjO
 T5wc9Puk7vWrEcTbSjElxSBhSx3tqyyCnMXn6lsSxUvqWyhgi2LKlKw7HFLzfP8B1XhvABsAQA
 A
X-Change-ID: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838295; l=5500;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Kcpyiv8kSzodXtCbqgE8vTOUzF2OMmRuCl39d3q0TAM=;
 b=VRYpoqGxmtC7E0bLQ99RxdYlQDfXqWvyrWj5+RIWMKVLtCw8nDjrld2yZpfKNnYhWyHwkz8D7
 JBs5f56jcdgCiVzhU1OHtEzFMTei0U8y43FyN/1WfotIAjg6bFFhaio
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

check_new_map() takes s_mutex from the monitor client's dispatch; a
long s_mutex holder then stalls every monitor message, and the client
can miss the up:reconnect map and get blocklisted (tracker 84003).
Patch 4 moves that work to a per-session work.  Patch 1 lets it drop
messages from a connection closed for a reconnect.  Patches 2, 3 and
5-9 fix older bugs found on the way; patch 2 is for stable.  Patches
5-9 are about a session that is left waiting for a reconnect or an
open that will never be sent: a reconnect that fails once the rank is
past up:reconnect is retried (5), or the session is closed when the
failure would only repeat (7), an open that can't be built leaves the
session NEW (6), a forced close drops a session whose connection a
move closed (8), and a reconnect after a peer reset that can't be
built is handled like one after a move (9).

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v4:
- Keep NEED_RECONNECT set after a failed reconnect build, so that a
  change of the rank's state still retries it; track failures other
  than -ENOMEM with a separate bit and retry them only then (Alex)
- Retry a reconnect short of memory from delayed_work() while the rank
  is in up:reconnect, until three attempts have failed: every attempt
  resends the unsafe requests and cap flushes, which keeps the MDS there
- Count a failure to allocate the reconnect message the same way, and
  retry an export target's reconnect after one from delayed_work().
  Such a failure forgets an earlier one that would fail again, so that
  the retries go on
- Only open a cap export's target, also when our map has the rank in
  up:reconnect: the map may be old, and an active daemon denies the
  reconnect and closes the session with the exported caps.  Reconnect
  an export target only from a map that shows it in up:reconnect
- Open a session left NEW by a failed export target reconnect once the
  rank is past up:reconnect, with or without caps
- Neither apply nor leak the cap_auths of an OPEN that is ignored
  because a reconnect is owed
- Clear an owed reconnect on a forced close (umount -f,
  recover_session=clean), so that the OPEN of the reopened session is
  not ignored
- Patch 3: fail a submitted async create whose session went away with
  -EIO rather than send it again on a new session: the MDS may have
  handed its delegated inode number out again meanwhile, and a tentacle
  MDS asserts when it gets it from another session
- New patch 5: retry an owed reconnect once the rank is past
  up:reconnect
- New patch 6: don't leave a session in OPENING when its open can't be
  built
- New patch 7: close the session when a reconnect past up:reconnect
  can't be built
- New patch 8: drop a session on a forced close when a reconnect is
  owed
- New patch 9: retry a reconnect after a peer reset that can't be
  built
- Rebase onto the current testing branch
- Link to v3: https://patch.msgid.link/20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com

Changes in v3:
- Don't retry a reconnect with too many realms (-ENOSPC) on every tick
- Link to v2: https://patch.msgid.link/20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com

Changes in v2:
- Track an owed reconnect with a NEED_RECONNECT bit under mdsc->mutex
  instead of s_state, so a stale OPEN can't cancel it; drop messages
  received on the closed connection (patch 1) (Alex)
- Keep deferring the reconnect while the rank is in up:replay (Alex)
- Retry a failed reconnect build for maps that came in meanwhile, and
  from delayed_work() while the rank is in up:reconnect (Alex)
- Wake session caps with s_mutex held in the work (Alex)
- Clean up a stopped rank in the work; requests and cap exports to it
  wait until that is done
- Reconnect, rather than open, an export target in up:reconnect
- Don't let a REJECT in flight override a reconnect a newer map asked for
- Don't queue work once ceph_mdsc_destroy() starts; flush it at umount
- New patches 1-3
- Link to v1: https://patch.msgid.link/20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com

---
Xiubo Li (9):
      libceph: let a dispatcher tell whether its connection was closed since
      ceph: don't read the mdsmap without mdsc->mutex on an MDS peer reset
      ceph: don't bounce an async request back once it was submitted
      ceph: don't block the monitor dispatch on s_mutex in check_new_map()
      ceph: retry an owed reconnect once the rank is past up:reconnect
      ceph: don't leave a session in OPENING when its open can't be built
      ceph: close the session when a reconnect past up:reconnect can't be built
      ceph: drop a session on a forced close when a reconnect is owed
      ceph: retry a reconnect after a peer reset that can't be built

 fs/ceph/caps.c                 |   46 +-
 fs/ceph/file.c                 |    4 +-
 fs/ceph/mds_client.c           | 1050 +++++++++++++++++++++++++++++++++++-----
 fs/ceph/mds_client.h           |   52 ++
 fs/ceph/super.c                |   13 +-
 include/linux/ceph/messenger.h |   19 +
 net/ceph/messenger.c           |    2 +
 net/ceph/messenger_v1.c        |    1 +
 net/ceph/messenger_v2.c        |    1 +
 9 files changed, 1067 insertions(+), 121 deletions(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


