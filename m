Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=WAqrK+jGco5lvqg00JMKCul/qLoaYzFqDHOqTbB0dHp9RVd/PD2dhanoOBZUXH/IFJZe
	 0CKKDuCi0sDLJrm1NQYLo3xPUsv6s7Q3P2wralriCHt7XThVD0P3DHVLTe5T5D1rSAXed
	 slxL6aQdqwCmB2m1cKwegbNjIerF94l9V6j/m3T95BFyFDE+EiUdP6vEPl755NglkL+BT
	 0AxHwGHuUTp53TWrtLJJ2JHpRXrnwCd2DaIqgwgWE5Kb4bAi8voGY2W8t+qX6U0ijrJ4k
	 zEEKVv9y9Drej7IyC7en7qonfCxTCaVjfxxZyG5aS/3ftbpe+LE9IU9ZDgx3NK5J+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
	b=28m1++CUkJv4+ygwOusxZIxEb05b4epYgdCpmLFTTQ/s1LO8EXECfDOnM30ss0mMSJSd
	 4whT0oJMNwpckXPlum4Bj5uuwAa9LIg8hNCmhFwXHoFVVZ5jh2KYcl9ZvqnRa14e1O//F
	 exTPkpUdyT/K1C3ET6A5JNOa6MH35rteDANhU4aaolyrLk83MCTquMDmVfG2VXco5zhyy
	 hf8OsNtNavD22BLR6tQ7oQ7zjCf72wjd5leA37okZKnKmTtOMqGfqb5u7qTzoxMu9UDe4
	 ECZNFbROTbxBLjDhF0ryXxA0wsA08Fuxpo26hPTbp8R74i26ufXkGXmJPEfKH5YSyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FCB606B8B3
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FCB606B8B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11167075e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596750; x=1798201550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=EIqQ0bDrh4/w0PWW63gHM8WVnjSBIrF0G+ITvE90xWLfPAEV8weonRlDlO5PGvW+zA
         YWeEkjhGNB61x5+Y81c4Bzyk/nIKpAqoZTPb08h5L3L+rOEkVQoetw8FfO8wwW6Xzgp6
         LWCcHzj+ds98TVOXq45OKRou6y8wt0k49FawAjUn1aG2W1ePxWJtLazpDRuTv8k3KFbW
         JljF06k16NnfAnc+ok6pkwFL0lr8sQTIWXeRPCYCJTz+05dk49f0f1D/sdx52sML6iAf
         g0Y3G1H0zrZaTUL6YCwdSxZuBBO/gXhh0MlvwzIzwPbqhM3rCm8E2G5cFeKblADOXHYs
         T5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596750; x=1798201550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=01IE4+GysWL3V368aG4lRSfVg2uwugFDI/8sJS1pdfBCmiRP/K0cobnyuy5VmEdFXy
         e9Hm0F3U1XPoB7DgbGak8aWFopf7SiK5Y9aJNIQucy7JKNMrzFK9kb8++iCsgkzLpYT7
         ieIBXlBe7m5JjHGgCKFW+v7vxSHowrkvmf97letDjdMtZbt5oZ6WJ55ec6//DPEipUmv
         bIkg3EKNZ5sXmmRtGUM0dBP9y5gXHSQ9blqG5q5DTtrecrE1CJ3K/aVeJdX1+wLVEMim
         Sf3OqnTwDMUo1+eOJuQF6vRjFF49bAyav9w+bYx5Vv3dVoUiDux+wkoKjtlnLIDORkwN
         d6iA==
X-Forwarded-Encrypted: i=1; AL+hErFrvUgxZ91aenjk+gmdT3UThK4rpaczpehHwbpNHNvedR5pXTNbZZzfz/i2ChtjcEUWtLR7XJFm7wzL@vger.kernel.org
X-Gm-Message-State: AB4q+uFLJ4yCIg7OzciWakzFLOf5GksNa+4wihNnKDsE8EfLOMM+iZeF
	phqiYJ7gisd2/k9kmEROgsMcxyVToTMmdVRYlzn5IH0/KsKK0PbAWIfHBovJyOkNv04=
X-Gm-Gg: AZFdTZdbpnk53WZ0rcVxtadJ8wUYo3Loso/K2d1KaHooIqedDMiV8n2cyvNRFTYAgiH
	HOoVES4kFgur+qbTv67ghd9EK92lB0FfOA7LPjFaPiW0lMxmIRTDbo5CKd3h0PzMuKDnI4ZlE7E
	imFIHQERmuTBR7+vd7Sfc9pqp6ImrC94IsgUxKBNNflLSlK9nPNQSGS2L6t3+1Wu5C/CfjD4Ni2
	m5sL9B1CsMtXQMJrMNmzMgCnNbmsQB2SDtxtGEYZfh4QhhYS48/BjS7tTkHn+5lni+AIcAy4ckQ
	27eO4zKtO7Cv1zLngUv2NEwn61bjGeUEjwQQ4SraYXGhzEHa77wTCMN3lFOkpNqokPyPCGR9+Dx
	oC3xdmO5REEtSTRtZKJrU99hlzh8zCFxmSo6+ZWbu5wAm6KywyKRwoAyinqwfclDfAvg+7skIEp
	pBzFuS2N/kFjXTgJeLlJ2KGbzLTzSHp63Ua85qR+XC6jM15yapxQOfACM5ITplXnevStiDPsmAz
	3pX7/NmUlUc4MpqGx7jLvjvAjoHlX+8hHOPvDeTksIqTAKQLkz1YoTapjhAA0iajZc1ExQDB8Pf
	6P9aZ7nJLP5ma7zREZCoN6CvSWdAAX1mRE8eYDcZ9W22a/M7pI6UcpvieO1OydE18oZkvFvhDOr
	CH7O/ztVkO3vfU7AWziYiBE8fvjwRnCqrZznLE6qsQiOBd8QKo44=
X-Received: by 2002:a05:600c:a086:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bda5ee1f80mr34086165e9.2.1797596750114;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 23/51] ceph: don't wait for I_NEW inodes when removing session caps
Date: Fri, 18 Dec 2026 13:24:57 +0100
Message-ID: <20261218122526.3429257-24-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index eda5b6c53ee6..b0716db87ad0 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2106,6 +2106,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2122,7 +2123,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0

