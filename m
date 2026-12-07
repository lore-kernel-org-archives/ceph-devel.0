Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796614293;
	b=ZmnH430+xH74JWralwSmWFMqNWHPlaW2D1/C56ENeiOY8s1PVdst6Mm6vKNImhjSs71P
	 uoJdbSRng6U6BBXw62xfdV9DjWTlKl/uNuScP+++hMZuT9SkZSY3l2UzyN60qh2+uxvBO
	 9h8+8CvH98kC4A//34YLcp7qHMqNArKjTmGAlsEqIJEVA1y0bbMgXmU1lV3oJmaAzArgY
	 +1jFJ6GCDjC2GIpg2TVRkiMZYGTVN5qAua/h9XMNjRvs12jicmkJJISoUBBAhLjmGL7x1
	 DBdOcwjWQ2b920q8wxhIvwKvyss8QNZutQvapvF3OPs+OFjVF/fTSp3YYyy3YmXe3wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Fxbv54Csvy7/NthpxuxrMgvUSBBLknwpAL96nCyflg=;
	b=3qJe6xs5wib/IQER0RtHONgdSJRNsYbSgVJhv55/k9eyrV8QUDcD5KgtT2nJktlek+Ze
	 dEe+JF4JSoz+d59mcLLiPwoFUqv3RyCB8IenUZCVOMe8ubjDWKEV+IszsSj7CwoXPqk7O
	 lILPUBn6kOVT5Djr0PDLbG5scjw2583BhoYpC1Dc2SWBXoK148ETAZS7/9NBykfQpo7bC
	 TMT7jkiYpbnNUgJ+gXO51vutY5T4Az6EapwOFacL0d83KbgEMzcuBqLjCZ1+BCqhNuJ/F
	 RehAW33m2JZvShn7NoxsYclPme/KnOOpzoOz/snnO2hgskStM+EbnRPdQJhg0csCVng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SuOPA6/j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DEC606A31D;
	Mon,  7 Dec 2026 03:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuOPA6/j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796614292;
	b=hi7mqwcCMFghBMrIWeG8AQws/l6ZotLI3AdUMeDnS4+YRQd3OPd8FFViPAuS9bgZuOd6
	 K9pekijGUgCAz9+VffJ7fRzNnvsf2g+g34YkS19aWi1wxAzUGnN8RRxdN6j6lTkdV9ZWP
	 l0FTR3lA2uAnFzB/CZM0MHitRCdi4yckX9kGm9+UaGOePh8Gi7U+qcA9+URcGV4iMhViw
	 DE1pF+mfleXsHtyDroFeozdppfQPZ+FYyR3rw6Vv2YxdDtkgzkMgBPOM62q6O/H1AZv/R
	 4bJ4oVgwO/5XRiadmaJZ8UG6WAvMKjr053ywUw4NoYOhjpPaml4OEhkr1+QnCoWb2Lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796614292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Fxbv54Csvy7/NthpxuxrMgvUSBBLknwpAL96nCyflg=;
	b=avEQhGTmvAZWSc3tSmppjlPpwjvuFO8BWIBokCfMmYZskYvqRDygs1BOMf0MvSKMJ4RG
	 Kr4UZr3wyx/HNzjvn561Bc6WXfmbiueaY3wUyudcKz31pHrElKQ8sEjT3E5DGuCNeicMg
	 ETLlF4YjWeqYjv4IGmYzqtir56OkK0jhh4Ptf5K+RMZmJbMJhj2Vcj17EEkI6xX8sU9JK
	 62YkjVg01dcP1QovuLAom6bqAoboyb2AYLXC0okR+yjG/+Jdywh/aooVrRHPf2Gx8OIqu
	 pyVTv7v6FzjM7XM3kEexmxJxieyizGaBNNDt3MlQl18bBsSULYetcI3LFS3CdwxiaHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DA151F0093B;
	Mon,  7 Dec 2026 03:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614292;
	bh=6Fxbv54Csvy7/NthpxuxrMgvUSBBLknwpAL96nCyflg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SuOPA6/j6+gFDGXEk9w7vdRtDathIBvo3AI1+DYzlXx5cw6gQjIb56FDOjirMLXJP
	 w6/6SwX1DpiBGI5GfVxBWWFvSOmyWbPbPRD9p1vxqXGGyq85UJGP1JemDl0J5OToqI
	 DXLnb3EE9x0oiKpfKphtcXv1RJ2neDRp0YrnDY07nBHQo19qA72qS4WPj0lM8IYn+e
	 JMtQUYzm6aOpWPcRYYHCV2yJ5qhxkN5zUoKkiEqE5BquxygyYf9QZk2paUyC+7O71Y
	 A+YxX7Dt/yafTN8rJZYy31Y9hfv6Tl/cioyFS5AJCfZNWdhUmiHzJAjXTxM6eIZSNT
	 Hwl4syFbk55kA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ADAC250A8E;
	Mon,  7 Dec 2026 03:31:31 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 21:31:32 -0600
Subject: [PATCH] ceph: do not copy unset bytes into snapshot file handles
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
Message-Id: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJMoFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3eyk0nTdHANjY10DkyRzC6Mk0zRjoyQloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loABKffZW0AAAA=
X-Change-ID: 20261206-kbug-l033-04b782b5f32b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796614291; l=2976;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=43OxBnyMVfvUVRS9lcB8GXXvBHKcqrLw6fpnEBFFURw=;
 b=kaPtImyrx+Cz2S+WXWKzAK/hrUfSO3QQEf4FVY/Ve3fZASGKPI37Jh/zDHutg1CBwyRXX4xOB
 JofH1rURRVWCzFyK63jICCQLSdo7oxZ9RDBNC+LbpfSFtdvxZp6OkMY
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

ceph_encode_snapfh() has no parent to store for the .snap directory
and for a snapshot's top directory. In that case it does

	sfh->parent_ino = sfh->ino;

but sfh->ino is only set a few lines later. So parent_ino gets
whatever was in the caller's buffer.

fanotify allocates its buffer for this 28-byte handle with kmalloc()
and does not clear it. A FAN_REPORT_FID event for such a directory
then carries 8 bytes of old kernel memory in parent_ino and copies
them to user space. An unprivileged user can read them with an inode
mark on a directory they can open. The handle in the event also does
not match the one name_to_handle_at() returns for the same directory.

Store 0 in parent_ino. name_to_handle_at() and overlayfs pass a
zeroed buffer, so they have always got 0 here. overlayfs keeps such
handles on disk and compares them byte for byte, so storing 0 keeps
all those handles unchanged.

The decoder is not changed. For the .snap directory it does not use
parent_ino. For a snapshot's top directory it sends parent_ino and
hash to the MDS with the lookup, and handles from name_to_handle_at()
have always carried 0 there. exportfs finds a directory's parent with
get_parent(), not from the handle.

Found by an automated code-checking tool.

Fixes: 570df4e9c23f ("ceph: snapshot nfs re-export")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Tested on v7.4-rc4-571-g9437ee8b6cf6 (x86_64, QEMU), CephFS from a
one-node Ceph 19 cluster. Before: FAN_REPORT_FID events for d/.snap
and d/.snap/s1 carry leftover heap bytes in parent_ino, also for
uid 1000 with an inode mark on d/.snap. After: parent_ino is 0 and
the handle equals the one from name_to_handle_at().
The other option is to store the directory's own inode number, as the
old line seems to have meant. That would change the handles that
name_to_handle_at() and overlayfs have produced so far.
NFSv4 LOOKUP builds the handle over the old one, so parent_ino usually
held the directory's own inode number there. It is 0 after this patch.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/ceph/export.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/ceph/export.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..8edad0c42475 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -78,7 +78,7 @@ static int ceph_encode_snapfh(struct inode *inode, u32 *rawfh, int *max_len,
 	if (no_parent) {
 		if (!S_ISDIR(inode->i_mode))
 			goto out;
-		sfh->parent_ino = sfh->ino;
+		sfh->parent_ino = 0;
 		sfh->hash = 0;
 	}
 	sfh->ino = ceph_ino(inode);

---
base-commit: a407f99619029b76548774af1006319f810bb345
change-id: 20261206-kbug-l033-04b782b5f32b

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


