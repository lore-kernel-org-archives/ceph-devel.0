Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972610;
	b=5HFOx0WDxgp6ameLun0VCPWfA38hcEKY04O3bR9Mrbwx5C39ZypqmXHFxXdXL+FC94ZI
	 fRLdC2c9Fa4xuFMijNk5AazMrfcAW2ggySDMCk/s1UcshLdizby95j+eWzn+hRgNn9Fyv
	 rVz4jnyjW3c8M4NRG7ftTmCgvb4IXrSZjphCmya47gIrlfGYQnwaqt/Nsmo/3JpOLqbej
	 Awc80vpmQWerA5ieGzB2+/PUpCjghmLoTz2k0wmS1B5bLt6cPW9GC4iUOcCOvmqpmt4Nb
	 1EtEI40YxV/+Rgyo8NgG9rEmu7ps28QHKx7HgsHFmojKHvDX7/b5HlrhMxgVj3VWC8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972610;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jYe+nK3s34oi9UPnTAB5ERH3Y0UG5MW7EDyy2m741jw=;
	b=jpDkK7whtXOcjwfYfMloLGMuLPsSwx5vnQZexAM9XAL5iWXiPbAVnphNXYvkTdsXiMMs
	 TPyB83gogF76TlKZ5paf1x7jWYtiKLsvCaFXACXXAlhtD3YKg77DeUNO0o95alLQkANcb
	 +tGBlPWIc2SJriXoZ/oAxF/AMLewV66smtYls+MrSPB0WFs5Ue3DVEyBCDWh19B04R1oE
	 vc/WJE6Uc2jrTmPThZ7tX9vO4rGbqE6kzuiThCkCs7ok0x90cKx21DewsPOcaYcCtA+xs
	 76M9vTU/Xd7jJyfiP1IUCzKRh4h2Vs7+DdAbw/ojUKUDxn/zEmrNlxfzpRhyjxFFb0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx7Ay7g5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE400606A32E;
	Fri, 11 Dec 2026 07:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx7Ay7g5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972610;
	b=fMsahAmWXE6sWwKI9tcJ1qHYO1V3eBgkBcn8xcxoclmTg61A932ydWsA/x43dzXoQtd1
	 lWqhxmMOeiq3RlUsBUP/5P8qcNFtptyxr4+Mz7HZP0LbTiO7R/5SbEGrHhTGTvK3x/kcZ
	 Y3To4MWBSGCRhDmiRMNRjgnl4m4jgfe2CjzkblFK5fCKsY03x8XHhfg92Y5a9dQDzPk6a
	 NUowgYbMTZ1hYILa+1fgJFfkmVTAu+8kDWMHEEIB3GPVTxN43Y/7H5XXm4XScuWAXMq/f
	 kRd2gNqEcXfLejv/I7rgjtm9EwAoTkFwfj7bIwcGmrp5VwjCfpeo0T3vu7zIFzzifxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972610;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jYe+nK3s34oi9UPnTAB5ERH3Y0UG5MW7EDyy2m741jw=;
	b=wv4zRx/E5jTpV5aW2cmr3NaGPYP7rR9MeRlCWvWsOt5IKBxOIhZVtg22epohYrlV+8VH
	 cowwHs+baAITQOISJZ4PAFvJxRrF1m9hfRSOBswAoBq3Fc4edAC3Sr1RTtjh+IVv/Dsc/
	 cDz4y+vE9WH+XJ0YS8e2bxihRmWFWhczxTS5IhWBL9G4fgYxr3ZwmyYZswZe6xz2XXa8K
	 cLfUZX3GRqlum1jlusrXwQIhjzGiR61p8B7sHATaFU6QTlVni78MOY3lSZJcjSh24iik0
	 CpoyNK3F8+LujcMyo5b5EDZ0F7YhKHjXGDJ54KXm/tEEygjnnx6kVLTcnaiVfLG52HA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D0551F00A10;
	Fri, 11 Dec 2026 07:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972610;
	bh=jYe+nK3s34oi9UPnTAB5ERH3Y0UG5MW7EDyy2m741jw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fx7Ay7g5ovNCyK6j2wwQgV0N6orbvmfsHLUfv/SMuoPklaykuIwDWGP1RhGIy4JG+
	 44+tB92CQHMR49M6Eew4kolj0RkGAOkg5N6nZ7unum4T2qDCK3weMovwOzPArAD4m6
	 3Aukb5Bfq1+PLwrDMjO6KuBCUUdJdMMxqcph4Hk/AmpfkzGPPDpttRXwho2JIM9Rfj
	 yXy/PRdMz5yG8UPL1t9RBSsEnWznbJOUralYbyAdR5T2Jp4mmfWdfBvIzihGY29Llh
	 CKIJY505BkcaXjW1usEj4N/rSQahktkhJtGc+EahJg8Pnbqc5taiFvOyziAL+TDXRz
	 0b/0GBVwO/E9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F230F525BD;
	Fri, 11 Dec 2026 07:03:28 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
Date: Fri, 11 Dec 2026 08:03:13 +0100
Message-Id: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NSw6CMBQAr0K69hnaKH5W3MOwaB+vtgZo01eJh
 HB3AS/gcpLJzCyYkicW92IWiUbPPgwrqEMh0OnhSeDblYUqVSVVeQWk6KBvudcRWs9RZ3TAWXc
 dXOhkCc25uikj1kBMZP1njz+aH/PbvAjzVtwM5zmHNO33UW7eX6NRggStpDVojVQaa+wmDkcMv
 WiWZfkC2xgzjtYAAAA=
X-Change-ID: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972606; l=2332;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=OON6ic4pyvT9XkRMp5SUzHZS+opgq9vdpxjOo4n8090=;
 b=vcapnd32BqoWkSHc2Ch9JmAa9hNj4xF5d4CBziNUDk1J46cdH8umlAYsK2xbDza7Eb0WizmDF
 W0JkYwR7GR9DBlQ5vPX8vjsox/nnC2aNL/Ce7goeafwO4wp/EEi2WKq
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
messages from a connection closed for a reconnect.  Patches 2 and 3
fix older bugs found on the way; patch 2 is for stable.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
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
Xiubo Li (4):
      libceph: let a dispatcher tell whether its connection was closed since
      ceph: don't read the mdsmap without mdsc->mutex on an MDS peer reset
      ceph: don't bounce an async request back once it was submitted
      ceph: don't block the monitor dispatch on s_mutex in check_new_map()

 fs/ceph/caps.c                 |  46 ++-
 fs/ceph/file.c                 |   4 +-
 fs/ceph/mds_client.c           | 824 +++++++++++++++++++++++++++++++++++------
 fs/ceph/mds_client.h           |  32 ++
 fs/ceph/super.c                |  13 +-
 include/linux/ceph/messenger.h |  19 +
 net/ceph/messenger.c           |   2 +
 net/ceph/messenger_v1.c        |   1 +
 net/ceph/messenger_v2.c        |   1 +
 9 files changed, 828 insertions(+), 114 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261208-ceph-mdsmap-dispatch-stall-7e4fecb5692b

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


