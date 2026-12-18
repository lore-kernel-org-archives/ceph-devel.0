Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596749;
	b=4XXaxUhQzv931NDASd0ytsiSl0GLHuU9p4NDVCVUXYmLnSlaPHB/Jy24pwkgmkubfGal
	 ZvjTswmYJejc4Rylwb7YYWayzxi20OKbTFCGVxLrlf+M+2hz4sHwXpZOhLexKzqlf9jHv
	 xIMqTuNPsbw/l6UPF2Z2QGy7nyt0gozyc3/UV7+RUtVxVI9c8m1yDKFSdG4htXSLzrz1I
	 xeVmZlc7J2k6b/g0WSYVX6U8JhhyINgExXf7wLHDDV5GaZwmnu8l2rX70hKqwa31m9gBk
	 otrWKhWb8Gx6oIV2Qj0+Fjfpu2lWVeMwyG298Tq/+oUtyJNFy3aYJ3xVDWTYV5EilDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=jukRzrOQy2SeVnCIHLsuRXT56nsgG7v0zkjnV98peFSzgIuSid57AhVV79459SSVbxzi
	 KFyEapCEGfLDMFSWRcWjXtssZ78uQD9hxWt7HB+c3SoI0rr5/tv07K2f3/ACQxWFcx9I3
	 9gO+sUpUGGkgaUseKyPbfZlOK63G+S337LoITOC7S6PhaThz3Z8wLanVNDmJcz4MZM6g8
	 HG01hWFME+y8iRLQur3LUuF1smoJe/35WTawGvhA00Lph6VjOF5FemzQkpvzQf+m8UeVM
	 1BIz1fb/BMMlL/5Pnz4FSDQ5GYxtdfIMY6r2zE9hA6M8PkbK7Pun4yphpBDJ+xTTREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8863B606B8B3
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8863B606B8B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13465935e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596748; x=1798201548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=GKqPMzYmGA6bQRLUMU6yJOZCIJuTuIVy7Q3pdGEtHqXpc5ziNkTBDK6XAhqmr34nfv
         Uv/9c/Nt+M3wvbn0lB4ICZquAmRmP44ee0cMlQOV5aTa6rHn2AdZpEfmma/nFxgGbhIt
         FbScck792WJD1yUkhaDA266IvwpftMSa+iNb2MTx07G5QL28P+qjJ9q7mgRu2POGfP96
         ixS8qA/ueiw+TtBbK7UucaUc2v5DFsIFaGEaxjpm6b9/5PRJRrwjNPaPGlhLpoiDIhhJ
         uiOMZ83ok1hw940QvMRV1gVKsZsoKG9zq1LSRZLpL+Z46p7l4ngyuwUun0+fpYLRkvEw
         fqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596748; x=1798201548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=kVpWJ5VQ6xZt7IwOP0a77dAmBnTQTxv4VuQAbR2lm2B11hh2+u9GCfgpA1rAaZnGzY
         mTMMsB/xOVg+jCEqa1Zak9oI7OEcl+3YHNMiiAK8JQ5cNDYM1w+P5AbwNdL55UHBSst9
         wvQfjA9VE3SVXXER5LV3jfNo1QjeqVa6240aBRJwx3MblhCNsqoyHyz+jV5tkhDRgLQY
         7XmZazoWwBDqlO+JaRvyOFOFs0+0np2LyyVeEpuXFV8u/JjBKJQGxFnXZ4I+v8Q6gV4w
         5pm4ptyHutCX782xQFdIw+3ro0mLZNbtfq2THgZAZm59panIU+WVrlTNDUFZsgHsKEjQ
         CDAw==
X-Forwarded-Encrypted: i=1; AL+hErHRC89ZJlIuiMN8HQjWTW9uLD8aZ2hoM1X6/8hVZnImWxNJjrLzHhleCwJ5ObwT9PoDT8rGZz5akBJI@vger.kernel.org
X-Gm-Message-State: AB4q+uEQoMEgC9ri0X/bttS8WWp2BHFIUndOuSRsFx+3v+oEoi8tiZJ6
	NZIVQNSdTk0njdxhOuZnZ9J7Y6Hg2zTAI8XpoGd8XDaFTCccvPG+J+OriPoo7E6WBqY=
X-Gm-Gg: AZFdTZfHhAiph00HvAMYxt4H4EFOqEyAhOqFrY+w/VDFx0nQuyl0vg9Rl1A509Daj1f
	W/LjVagofkoQQoJhE78tUKA7RkzwTOUANzrYhN1m+sZegKY/j+NwsdmXjk2QXIz8LqG/i2DPXDd
	ceowu46DW3rAv+PWSPPpvXKXd90CKojYC1j3f5LWSGhwgq1yDtBqjcQT9C+z/TZOSj6BpXdOtQB
	mW7mWZkY7poR58wbj8v9l0C3+5UXNah64VUxDVBE5O1Io8mqox+Wk8c7Y9+FwWaoF6E4XbmqX88
	SlwwDGjJyEVJaXkOPqbQcty/1nddOBNHAowjtGB9vsPM0VuqAVXvHRG99IEsYVnwirOKHIDQCgO
	tomnUDJv6HIrFxZCD0NBlXNJV5tAqL7ETtHr/gSdYQ13Vf7XVY+e+D5EAzeWc8u6abV1BonOe0O
	i84qDaiP67ECrilCVckxNGZUGZWWptpkw1NVYVoQhzQdQvhYyW+ScD5wYUFXvJhymrRoj6syGJE
	L/w260wty+yOSdOcIWSzOXk2u0cT/kCMNaklSHKAzjEd3niqkHV64shPPdUcKQyal30gyRDW+13
	XxZE9HSL4zEIA8CLiNzsmezJ9c0k43NyEI2t2QQ0QjqzOatPFNdgIwBobIU/P2i+NGEl5VqMOzj
	fGe7LQGcgYKWJnHv7aVUUaxgaLjyErVIfz3J/oh1meVl7Sbes1Ks=
X-Received: by 2002:a05:600c:4686:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bd9e0b0472mr92677085e9.11.1797596748051;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 20/51] ceph: don't let session recovery override fencing
Date: Fri, 18 Dec 2026 13:24:54 +0100
Message-ID: <20261218122526.3429257-21-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

maybe_recover_session() checks that the client is mounted before
ceph_force_reconnect() sets CEPH_MOUNT_RECOVER, and the latter sets
CEPH_MOUNT_MOUNTED when it is done.  If the client gets fenced in
between, CEPH_MOUNT_FENCE_IO is overwritten: requests and I/O that
should fail go on, and the fencing checks before reconnecting sessions
and exporting caps pass.  The CEPH_MOUNT_SHUTDOWN of a forced unmount
is overwritten the same way.

Change the mount state with cmpxchg(), so that recovery starts only if
the client is mounted and does not override a state that was set
meanwhile.

If the state was changed during recovery, abort the OSD requests again,
as a forced unmount may have done that before recovery cleared the abort
error, and skip the rest of the recovery.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

