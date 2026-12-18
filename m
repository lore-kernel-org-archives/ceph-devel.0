Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596756;
	b=Ni6+4TOrH1b2aYfMUFZIFODTTYV0wD5/HDvIALLShP0eIaLBuXAWMU9/BplCdmMAE7Xv
	 0n8iemF0k2g1kOG8x+hiYVTJO5UMT6P8aJuex18tTA4lYN4kvI2I7RGKJRYVAiEPJGZed
	 lpqHh4mkklogZ/v18d2Yw5uyVoUflAEVkGV0tCgc2M8OifYBLc1RIwgMA7wm6iZklWuj6
	 mwUqkXuw7uPJP56dL051OhtHLJ1Wq17iDkzTPTU7bC80NdWii8Khcuc/Jw3s5lm8orCcK
	 kfEgKZ7dgD5tSvWkuJ6BOLgMbq0InNGGZEJrX93gFkgA7mTKPJDP/LreuPQcK0fWvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
	b=brYiX1S3MUXHLpdkigIscQiQxl0Tc77c/ycbRIrOsXzzXskmLpCQLHDQ9Pmq2eOGvWV0
	 GTMTC5QpKzCqTT3VCq7zL6wvFfhZ+4tfy81TVBP5KEqRsY7pwnC2guClkRh1xxoPGaNiK
	 W/uiJ9qAnBhHyyedr5stOmQMHcTygP1rC3FlQEpkCBnsvoBkP4NJWQ9gAsjo82f9H84hJ
	 Fl9PMoKVEFzP7STDWOdVhyAsU+YYCWuBC9MTfmYCij8R+I5Qctm29y+aP7ZNG3D88PfWP
	 4QvBMKqnHwN1Lb/DcCd5bePTG4/qGezDtBUResrzUXovHhnBmbRrB1TU8l4qD44VINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8207560A3818
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8207560A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so15985885e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596755; x=1798201555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=bteza6+UKYBONaT5Ji17reRh1OGH1526D1j8gTw5IDPlyZ5QcgaKLLkbykeICuqJwS
         hyzVc2G/tPC5Ebvqh6iXGp78IfuhMVT1xEbn3sGMWZqRxmVoWD9IsuDYF4+Cot7wav2n
         KolR9jeCmDZqXMC4/VP4foY8MWWbLVpbr54dSsWQuifPvfaex+r2v+j2xsCYmZ39sUoo
         gbZSSCTkCdhdWUg3ceeKx2la4IrclOACEgQKJQOta+d2OJNfRUEGtnTHEvh7MP4a1okm
         9Ps7/PypeVPS8gSfo02yMNiT7mqpXVwjTQENc+yAhFS1+EZnJhqXW0NOvSsia4Y41mvs
         wQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596755; x=1798201555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=djufgKyngidz290fwyQ+ZHRpT3CXBSYhdxm85LfSHF5ZeImDB5D4BcmeoKimqQMpcf
         lWppgfiwY+ON4EVoJlELKwBvhssIeiuFJo9X3idLXvEh7AOzOlCXEMLRx7RWuKzO8DJL
         gV0Arm8caoMI6VnpdUoRBAG/90yVq+XprM6O2RunwX7MxFfQLKjnMvsjJmSS9OI/Qg0X
         lWvDfciTtFL9Hrrpl1Lo0J+Uj5QziyE3zgNwhdLr8pSgYYjKyjrVGr18uhU4fQ5YAPA+
         +Jt4vxirafsSnhVS7us0p7X2oTF0x/KJmpxPTQwgsP8S5cfzFsiQQj3Wl25A7h7esrTI
         ctTw==
X-Forwarded-Encrypted: i=1; AL+hErE/s5/AJyf3+nL3LpaoXGxl5QG27C9I7E+mS6BCM6pxzTITa644NvtudXathULwmXrODLMQIMk5SPUe@vger.kernel.org
X-Gm-Message-State: AB4q+uHbydC21Z/vYlm28ABhR651gxq6tOzqzKMdLi8SF9pEgg/xHCRC
	HkAmgYuaTmdIoiudYvMKZ2bSVtkRKxH09PmmdPmmcThhmxKLvZ29Jc7OmeiWyrq3ImM=
X-Gm-Gg: AZFdTZf3n92ovw7X9gB+aAOgJiUNOPe1UY+Q0nLzhN3jF50zZSJ7EB6Jl24TT8Matrw
	6CkT+57u83sLmwsGQqTabfgRo9a3FEEOzTtwM5LqDHL+P59C8OW+1ov/Mph+YTDlnircHiwjU/G
	FyjKjFXIyFNyFeKFN411jp6TIvlZmKAamJJvfr0lG9NvUBpOsNmNqgSz7cQdQuOrt3ioIFCsGvJ
	uCPKC7iYlJU5FB1D5kr27+w6zig8PP9YHsfqiq07+XmpzYxB/5xAgcyOlgkWEgO5UZzbVsYrBMC
	iz9JcG4I/P1fcRnRM+sz393MW5ZYE5xkLqKIN3QxqW56Ik98zkLyEK4CSauX5v+mL7FCWU41U09
	/Vi3VMH7p5a1cAOyOZgHQcjSEMeN9nF4p/ZNnlu8wDNm3rIjSNUQzEZXej/1i9mrrDP++LKCmOK
	4mOKGWcL9Ww1Kl+kN8Dm+kuJ1Tk6OSjT2RtInlbDdHkzfYHpAOTkFicrKjObWmDsFXyFUSGBsZZ
	6sdfY0YYAtz/pTQYJE3zm85MTyTw/1EdeyrglIyxKNh7jB4QQoOPJzEHIs2HzG8ejIULdFsE+73
	AiYqm9G5HWQZcp5bdp0ndU+EciEZjv0mRkaDoZBkAZlJRiqd5UQxalCaDrjZmvwqKxFhZ3A3N8S
	o4ogHb66zNTv5/3/+GmEgux3+wqerMP36nfJdOlWiZg1l0o6RQzM=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32693595e9.9.1797596755043;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 30/51] ceph: don't move the cap of an async create to a torn-down session
Date: Fri, 18 Dec 2026 13:25:04 +0100
Message-ID: <20261218122526.3429257-31-max.kellermann@ionos.com>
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

__do_request() checks that the session of a forwarded async create is
open before moving the auth cap of the new inode to it, but a forced
unmount closes and tears down sessions without mdsc->mutex.  If the
cap is moved after remove_session_caps() has iterated over the
session, the cap stays and the BUG_ON() there triggers.

Move the cap with both s_cap_locks held, and only if the caps of the
new session have not been removed.  Only these moves take two
s_cap_locks, and they are serialized by mdsc->mutex.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index e84709ed8a1d..ecae526ce541 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3792,8 +3792,16 @@ static void move_async_create_auth_cap(struct inode *inode,
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
 
-		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
+		spin_lock_nested(&session->s_cap_lock, SINGLE_DEPTH_NESTING);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			spin_unlock(&cap->session->s_cap_lock);
+			goto out;
+		}
+
+		/* Remove the auth cap from old session */
 		cap->session->s_nr_caps--;
 		/* keep the position of an iteration */
 		if (cap->session->s_cap_iterator == cap) {
@@ -3807,13 +3815,13 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Add the auth cap to the new session */
 		cap->mds = mds;
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		session->s_nr_caps++;
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		spin_unlock(&session->s_cap_lock);
 
 		change_auth_cap_ses(ci, session);
 	}
+out:
 	spin_unlock(&ci->i_ceph_lock);
 }
 
-- 
2.53.0

