Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=NM9kl5iNU74b4et9rkzXYGNUys44UOXDnZMQZT6rBusZITkeDZW5n6CghqRKz8epPTVe
	 j+AIjGQ0XEE9bo9Y+f6uf3or16urN1pVHtUdTFD9+18YXnyT8S7lkGtSmAWpl20vvt0Nx
	 JV9iSi18jojmMW1v4n+zP0yowffVvxQSSuAkxU3fo7EjRcpNxQY71VQZTQmRRJwF7jZwr
	 vC8h6DQ8PUdPaWnJHgvF6VLLQlBhklmoj0hDVszVDzAjBsjQMUoSdGGaP2GSMOsB80bOd
	 mVafBnmcfEgNmKh0qAuQ0sgx2cfIVCrDdXVsGwgDt/V6B3RhicjelaDPqwHgbHMaB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=PVBPUXXcCQSW8DvrRH9xKgoBI+j8xG3MUd0k63YhO9ECfq4ddQJugQ//B6RK0PIeqJQ+
	 jgtCEyxWHPT0jn8dsdX50PZDjsYc+Bn+SDMaCzLOPRIML9+3C1/7B1feDsxefuJRtvIli
	 yc6x39JPZsN0BES0wrf+n3W9PJOgD+SDOP+KRYdInicj8X7O33zFwwRlsS5hUgMpOcQ/X
	 N6sUaMKdiuDfbR7qgDAg6m1kpioYlG74xtMEpd/mbvL9+J9TSXZrg0nJd4gtpWcmeBzIp
	 PEBpLqM7DqAqL+mUwLY8sG2OIQz0O6b4H4VPsM+mWVJPkxZhW9U1EGqBYK5BhvPeiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E9B606CE48
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E9B606CE48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so562917f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526815; x=1798131615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=YTrkq6p6s+r8YVPyRZFXRchZFXTPoOdNKhWnvtCU+DJRdk3yXiIUTCC8CxT7P9n67f
         Lgstc5WCuO1doDiIXTe25BEzrSNARHd1aLtvHIQ72HNGZlm9y4P53TqpTxGFJip/C3Xy
         X3DLA7gj3ypwZ+VywCnuCR6cHw0Ab65vKkN21XK9jtVrbl+r72e6UDgk8LQjCqRJakkx
         VLIFpq6krIsOmCtXS2NKaA52xW4ORAsLv22tUC48bgh2+BrbyFup5QKtFZaEzIcCGPc1
         G654ur7LC9o4reUxHKDbI6y9raKF3LqClnG/Tke4sZhNUktTq9PFbiva2bgGQnJCcqeG
         ksNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526815; x=1798131615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=OOGRHqX4dBsuzzunPIm7qq/LjAnvH1QWfQ35ovT3iEc5ImtvQJS8iIaUFGGvrF+IYb
         IkiUhEFOXLwCH+eSAEalfjLcVkaXnKym/zNt7jVqXZGya1fxwKPJquKqmm2N411qn1er
         sv7esn7+z0qX+0n85h2XKzhgu7HnT1nxTG8aBne2oFp72ZWXgT4Oo0ZGTwY3ip7EcAuU
         gDhLscU6W3Ff7mOzTlRdVtqqfyBL1FKmTHIrf/GWRXO1esmWdLpYbCbcDuWgjP7qOC/A
         fE4x9qncUEjUFhVAxHtFa2lYNWJDsjUPuyICcwMvchIfvWQ+zQynNUyIKPS5T5KmS3+h
         wy6g==
X-Forwarded-Encrypted: i=1; AL+hErGlivrgMKzz4UO5S/NZ7DNQGSD3C960BGutG0AxCzcDZ/gq91LrzidQz3RECBV5leY5LrzDoxehIFQC@vger.kernel.org
X-Gm-Message-State: AB4q+uE6cZJXts179nyoZwUPhK7sSyhh2GGXMv4m+FTaFJYnekNKdZSY
	fizaxoWZMKkz/NDUVje/bGjmh2fiYBJzETp6an6tZe6aohFWaJAzRFnrwjhqUeTIOo06/rvB8jj
	GRS6aS9U=
X-Gm-Gg: AZFdTZd28yoNpX/wyF3JAcGQkitknHrj799cbU55vqaMwF6EdbqzOkM+pFf8YnOqxne
	rVqrIaZVlKt+eJh7RAnFQE5GgTHLr4MUvkqX4CxzfZ8VdTgBj1iCM+Ipiww0k/drxPT2ZKbeneI
	W1bezckvI3rBmkbaAEuGgJrD2G/rpEZGxIvKQQN25To3Tl8kPMrSH4KsWorN0wAhGpEhawd/DV+
	2+epf4LqEE9WZqCm1Hg2HCdhFZVf+9mAk92CYAzKqQsH9Oq783iTFvogu59xko3WAQYfmDbYtAq
	+H/g6lzz8jjCRLXhJKDWt/qfIA62oN6xLlC6eh0EQqFyKf0K9GNPPLUExLtOh6WmaSohSC9OW3r
	7iYuuxLZSaZ8NxzS6Zdc5nZXhT6T5aLaefEIOxf0Nkmws5c2NpOoZpHX6CS3XtuaL1XrqQLsm1g
	rjQGJmIbk4jh6t7p8x1nMeb73KFba8vNsbr1KEfL4hUTJLgRwPEWbF7/L7ZspLQqOWTLH2WXR36
	+T+heZBJkJMKw+0iT8ll2rWZ7pUQqnkIb9XO7uT39YfRrAOXObUyC91dxuEc8vGg4Xi1t++2o9T
	qCOzAY4Ov83PEO8OoGJOt3BfaXoomkE8Y71Y+8zS3jbrO+EuZq/+QSVerLun17v4MVb7yg/ctvI
	Gq9Bk9H89DO3OkVcUIjFZBcWZZU3QxIHft34x
X-Received: by 2002:a5d:5c89:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4ec1f67a8e6mr3993613f8f.52.1797526814666;
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 14/43] ceph: don't let session recovery override fencing
Date: Thu, 17 Dec 2026 17:59:26 +0100
Message-ID: <20261217165956.2732454-15-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

