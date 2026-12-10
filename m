Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796876572;
	b=zJxkzNiqnYP58QgcEc9uBD/dHkFunkpxrOh7O5oTAYjdw6Vn3VcVoU4t7Q/GDVC2WY2E
	 azT+pmLELFUHWlmUpDUS6ei1YxGkWFXpL3WLsEkrcbfWVy3F+QJStTRw314KcyMTklf7V
	 inzkLXNJvbLtjzLSnB0a5LeVvYNsxDzdc85k0rDdwQITq3qwXOEL0jFAEba4UfHcxr0wt
	 ADrAfvEIWkinIQtWE1eZtzHm07ot9y+kPlFwY0s/L2+0rExj1qsxPIxVeqiGyv+q2wu+e
	 CVErD4mH0MrRIhxscOZ3VG0y+N0IS73BnturU0FqIIxwyn4qEkLL3jsyRzK48T+q/VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876572;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BhEeROClMnoijsI5kXvO1nMYHsooUiLUEv5YyInjiO0=;
	b=SpvL8EZh/rMMmd6IWfSpZ3NayMJMEPv2y0sM/VlHMo8+mmHoaV2+I+Bg+whnSwrwvLE6
	 83zKHEscGWfwO4JkbK9LC3CLTOG754/HzvgxlgERksY/2alMi1fx7hgg9P27ke89ZD8LK
	 fJUIPSjz7h2HS0fSs4Ha/nAH1q6pRVRuiuREyhGe7BrbGnnjGJ/kuJvddKcqhLGacr90u
	 MLsKhvEKJ1ADTiboqCYxUgddEDE7iMS7bbLIACaXdGfWgp4JneltD6MrcEFUufLNKe5fx
	 RIq8uB9R/j31q574Y5eNeBWtBd3bBS/pXUBspafdy4KPnWMI3/ubTquFYnDIq5GahlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZFCXOlI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D8C606A31A;
	Thu, 10 Dec 2026 04:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZFCXOlI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796876572;
	b=nGjGznwmVe7DG3wzdem4wqXXVOX9WwCvAW2fwBdn+8KD66FHS2ZSQTZDdLJsL52gPq4L
	 IeVLQCRa8fUJgP6IO05YLWx1bBjDbE8gNp0r/JqNwWSaCx2wghc+raZZDq5JVOsYYHVgX
	 NQPIJjBl4suLI3xSevlXgL6O7+NmaQ5aQPAx5xARx1hi7vwn7L9GqTqH7Mn//DsHHZi6w
	 mJPSFoSyFbGUZolv6sLuf6umu3iGfR4it/kG5uQwzOmR7j+OACc9UiLEmbjIepKrX3hYb
	 J5xCJmqBcSFIStegw9kQBvD1mI4q4A0kaIC2gWv9yk952ikf80kfabnEUG+iR3X6Vrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796876572;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BhEeROClMnoijsI5kXvO1nMYHsooUiLUEv5YyInjiO0=;
	b=fTzKZ/LSriY/DATZ+NTYUFbGl2Rx0cCk/Ltd/Nt7QpHwjM/Lkjsg1b+b98S35pNMrQqO
	 pEjcCFkpVbDgk09e3Fwjj2vQ8rsmX8Vk7N/Vzc5aXIXm7MjNY2BJviiREbDfa01zngB6Z
	 jS2pLI//hTaVPlb+Uz+b8DgQO4jD/4ElDFD+Tj/BWo27op8MNxL7l5o6kZWN4oCTWJIPi
	 qOOEke/cKKTbOWa3bckLSVipjvvDtexXJoSYqSZw0H0nsLAz/lf5BaJU42ExcHP4yCEFI
	 ciUDZiWEJ3OTuBnMYOIW/00SOGKIysS2ozFXpreN5oSLdP9RkB1Z5bUTcVHsTtnA85Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 650AC1F0092B;
	Thu, 10 Dec 2026 04:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796876572;
	bh=BhEeROClMnoijsI5kXvO1nMYHsooUiLUEv5YyInjiO0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KZFCXOlI+ENXvT+Z1oe38WV+kwekldlMMJwe1hSeY+WriDZGYpBPsrjkAVNlq46wr
	 qck2sW7BIhbHGmo1wYqOpliHJg6zWU2+L22CU8deGUkfLrN8Tos4MbisyLNPJul55O
	 A6kWjSD1eTS+JVoNy/5u1Kg+gFornV3LBWhhaxWCRZl5QmVa17+UI8dl63bWiYbaNp
	 JtkNU7x2d6BOZA3EyOpdsDdCfglxfhRLzyv/LIOzCuStV218KYI3QEATmkcP0ict6F
	 nb0XbDXZYnjNzG76L3hPcqj2woZDBeYY1CAKezBFWsshXTGb8CjtRH3vuBQ+vBjT79
	 C1xKvpkWUR4Dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD02D51D8E;
	Thu, 10 Dec 2026 04:22:50 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 11:22:50 +0700
Subject: [PATCH v2] ceph: do not copy unset bytes into snapshot file
 handles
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
Message-Id: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
X-B4-Tracking: v=1; b=H4sIABkpGmsC/22Nyw6CMBAAf4Xs2Zq2SDGe+A/DgaULrPIwLRAN6
 b9b8OpxksnMBp4ck4dbsoGjlT1PYwR9SqDuqrElwTYyaKmN0tKIJy6t6GWaCnnB/Koxa1KNEP2
 Xo4bfR+te/tgv+KB63gO70bGfJ/c5ZqvavX/dVQklpMoJDZrG2qxoh4r7cz0NUIYQvlvO0rK0A
 AAA
X-Change-ID: 20261206-kbug-l033-04b782b5f32b
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796876570; l=4175;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=MBzo2wcXreZrZzMclAih3KDwaRg5Ofw9EEcNwbP3UcI=;
 b=DJ/KIDxRcjbWt5P62i9hlSSjq2r+xQqjQffP+6FJ8VhL0/Wsm1xdhBr1jozIeR6eN+hDJbNZF
 0IDq1+CZ8h/BneMMI/fsU4Pi5l/LGtjMJhDOXOt11sZpLpJFujf3Dlr
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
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

Clear the whole handle after the length check and set only the
fields that apply, so parent_ino and hash are 0 when there is no
parent. name_to_handle_at(), overlayfs, NFSv3 LOOKUP and NFSv4
READDIR encode into a zeroed buffer, so they have always got 0
here. overlayfs keeps such handles on disk and compares them byte
for byte.

This changes the handle that NFSv4 LOOKUP returns for these two
directories. nfsd builds that handle over the parent's, which
starts with the same inode number, so parent_ino held the
directory's own inode number there. After a server update, a Linux
client gets a different handle from its next LOOKUP, drops the
dentry and detaches any mount on it, once. No value avoids this
for every caller. Clients also see both values already: READDIR on
.snap returns 0 for a snapshot's top directory, so "ls -l" there
detaches a mount on that directory today. With 0 from both calls
that stops.

The decoder is not changed. It does not use parent_ino for the
.snap directory. For a snapshot's top directory it sends the same
lookup to the MDS for 0 and for the directory's own inode number.

Found by an automated code-checking tool.

Fixes: 570df4e9c23f ("ceph: snapshot nfs re-export")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Changes in v2:
- Zero the whole handle after the length check and describe the NFSv4 handle change (Alex Markuze); test over NFS
- v1: https://lore.kernel.org/all/20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com/

Tested on ceph-client master (a407f9961902) with and without this
patch (x86_64, QEMU), CephFS from a one-node Ceph 19.2.3 cluster,
exported by nfsd in the same VM.
Without the patch: FAN_REPORT_FID events for d/.snap and d/.snap/s1
carry leftover heap bytes in parent_ino, also for uid 1000 with an
inode mark on d/.snap. An NFSv4.2 client gets parent_ino == ino
from LOOKUP for both, and 0 for d/.snap/s1 after READDIR on d/.snap.
"ls -l d/.snap" then detaches a bind mount on d/.snap/s1. NFSv3
LOOKUP returns 0.
With the patch: parent_ino is 0 in all of these, the fanotify
handle equals the one from name_to_handle_at(), and the bind mount
stays.
A client that stays mounted across a server update was not tested.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/ceph/export.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/ceph/export.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7f0099280b43 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -57,6 +57,8 @@ static int ceph_encode_snapfh(struct inode *inode, u32 *rawfh, int *max_len,
 		goto out;
 	}
 
+	memset(sfh, 0, sizeof(*sfh));
+
 	ret =  -EINVAL;
 	if (snapid != CEPH_SNAPDIR) {
 		struct inode *dir;
@@ -75,12 +77,8 @@ static int ceph_encode_snapfh(struct inode *inode, u32 *rawfh, int *max_len,
 		dput(dentry);
 	}
 
-	if (no_parent) {
-		if (!S_ISDIR(inode->i_mode))
-			goto out;
-		sfh->parent_ino = sfh->ino;
-		sfh->hash = 0;
-	}
+	if (no_parent && !S_ISDIR(inode->i_mode))
+		goto out;
 	sfh->ino = ceph_ino(inode);
 	sfh->snapid = snapid;
 

---
base-commit: a407f99619029b76548774af1006319f810bb345
change-id: 20261206-kbug-l033-04b782b5f32b

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


