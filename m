Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839566;
	b=oT+dAH3Sl9tdkS0KCRfP9I8qxXYrxS9ATdoR6IHVkV0MBZIY+cwbrDnp6Yj8atKUkQ0R
	 +X4TCdywFGTw+iHhEr/SKy2SMnmlpseIiC68A1JnvHbLaXkU0nORUHqFu8N2qm2AQiaWl
	 0oCkWRqBwKinhwnJl4tS/tpSxoaNIXCk8Unprs1CTqy7WBSzNpLADxirRiflcUhX3Vn5K
	 njBo9KWnQ9ykSc9hZ7+STUqGOzMroWaRSOdW/aUmTc5GSE8E6GaKFGruAgiWEmBs8VprT
	 EsUJV3YX497By3eFlMieDjEIS+gl2r8uzdbAPH1SaCRmtlEuIkNrVGCHpl1xZkV2CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
	b=AUut0gzdYZKF6489QOyiIaS4kZ9f13xR56RCPBaJULsyVK8hRbapsvMEj1i7WVCrX8J9
	 BbK2TbmG038D2h6kfG8GZ1CTeHQVKFHeLnRFetWSmd+tjfCZjvHfgMXGEBTOwoL1DMVMh
	 Z3OESl8d1gpJjuKmBI10DppMBbrw0UoeahF8biGkiu8ZG4eLRmm+UExA1CJFOxwX/TCMT
	 +JkSEu+InWMP+j3lWdB9u8hup2V22WYyrQzdwjYWTH2HVlOmvZHQcaqLVKLVB6xdNwo9/
	 k5aKE/MDV+HtvjW9XFOf/LLUmfC9qp/mN0iO9aHWWh2VYxf53jVF5TtRwXqTXWaOFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="aEA/JA19";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9402606D36D
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9402606D36D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aEA/JA19
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1479273f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=aEA/JA19PwlTczb9OQ3Y80ZATd6gJ79TFi8V4aOal4RuQYDZuVaIIAGHTfIQnwbKyQ
         zhbVmmoHyg7eZh9Y5zQiPBy/AdIC93XJip0nJ0iRYWxRIuiTnJBxrlJUKhRMGpz6M/63
         kOfA9gLwfdrybDLnNgvGed2iNIxdgYIfRp99JD7jNuGZX2fnN4E0xYREb8CepTXmH1bg
         LejCq/musGnos1D8TVm+d/7V5vqm+I/WmZ1RVvecF9XZ/PcSCMPzOT6+974o64YWupEu
         vBZ/UHj2C6jv0CB5qZ7rigJUSFk6pBCBXCLe0E7DUdi79fA8Ir+zzsBtJdiFFLrQqvrb
         U6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=CAbq0+8K1eydGa/Pb+hLdmefVGq0wqAb9pRwUd80y++gCyjM72YVcgh2wvNEAUw7AY
         8ztbWn/hqt9qfi1flExlICSdW25EqMMeBOQnmlaHLkpBencyDPNqmAV+yFsA7D5RTJEV
         DifN+1OB+KvmMu2uYo70jzqLN44prPTnaymFLljdne3FUmSjLQ66/WCOPpuqdWffduGO
         oWANkFYVav3Kj3R8iaWJ0NDDfjSPpGm0AVXmk/6VwI9GhooDKhLHQgvCxn/yZ+Zxhuhi
         1keQXoteYbk/QdeHZlE4k6lpH3X52/TwsTscF1KoLVsEznILM16IQmKH8P9K6XpL9Rtk
         pLSw==
X-Forwarded-Encrypted: i=1; AL+hErGmDmJH9xeyveW0B6n8dh8VNoPZZItwhpDUWsz78iN5nL4udThV69/zDprkDFW19ggN8DspwizFx+dY@vger.kernel.org
X-Gm-Message-State: AB4q+uFPkIWcZi5vITne5UsOjEKLGZWyysCRubsnhS1wPzjgo5bi1I19
	DQ68gMOKonkk0VwNw2Q5atCqEL4NEe7yL8OUbFilO5cjy1OjaPSfGo3diqkWXMGyzOY=
X-Gm-Gg: AZFdTZfKKzpfwgh/XDlJ6ynIQ5/l/Py9hw0+OD3DoE4D9ZWsUpaSlSOo1sTXvrMDTst
	8PDWksLM6YCIbKvkmrf2gUBMX/Buh64u6UnC2WPcjrdOX9HTW2yZc5Fl134lTsHA52iJchmJXHm
	DZewJ2YmYEwbsHEB3qL1Oc8uykJ5BimJuSt3d+so2Gswq94P4POez1BhUF80xds5chynfeKSm67
	dT52HP/cdpsSx/A7hAwOvoV+iGAqRpAc/8qX9uA40SGbftvLDmpIMm5IZ6DtDe1kdsQ/pwtC+ZT
	OcTc6thBayfA1jaRhJ7jzVj5SH/Gi9ZOGDxVYMsxeoLNonLj7XFuXw/Rko7REHS7sClojCmse81
	OvBNrSkRv3v0S5W5fH6xpIYwdRttx/35fvunH8Kuovx5yUJaK+8qy3Csm6Z+iIV/wd3TgxMwz1v
	LuCaqjeuO8sFZXZ4CNsPe4VR+a/3GYxNaoO7uninN80CIrV1oydGwbMt91/RRxld2EPiecVecRU
	MhCLKZsGk0hsKNeLBKFLpbaQsC3X2I9LdeR5upjP83mxQG3XVwG4CedyXy/Wh5LJB6FIisXD9Gp
	wfmLqxeIIVCDE1sHURnSN7uw6Oxw36zJrsauIlyONPvwWMK4dxB5TPWCJLJLqNUF+7yZHlvsq5Y
	FIwy0x4PW7AKkenbql6R35up2BGvk4jLGnPqxhmAUEBXXVZWYJg==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10176964f8f.6.1797839564378;
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 26/64] ceph: don't wait for I_NEW inodes when removing session caps
Date: Mon, 21 Dec 2026 08:51:31 +0100
Message-ID: <20261221075220.308494-27-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
index 4f6bdb8935a8..39688c5f22a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2117,6 +2117,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2133,7 +2134,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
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

