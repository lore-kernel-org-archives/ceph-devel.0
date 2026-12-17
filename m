Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=eg/22sGIR/+ycLSrR4GpkYi3PbLre2BE7o3BMaL3CIxuhk6SHqA8nRGGa2DinUuhp4+Q
	 tvJxT7B6Jt51okFqjlgWpJcU4BPo54kwaws5NHbieDKZlqnmSr3cKkQ+/qRrCVX/s++/D
	 K56qCLZM6I3eqpIr18APhzulhUD/4VQiiR+TIpCUL6zjcPqEmoUyl60wtNOd65NRMWar/
	 wVsCmjxRvc4tQJ8E3zxF/twsVC4ycnRdLxiJ6OrySVHcHXzXvRnu7Qz0P7NYUEWxGXnmi
	 tprlM8P8y9LK6K2KTw4O0apv5JOTd45sO6u1U6FLE1DkqBIxU5gZgyiWxpaMZSchviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
	b=3g5ACWN2yrLVKQMv3slHju5YXIYLoYE5LV4Im0DZngHRwaO//SUedgU515fG7rs+XeHQ
	 WcaV+Jp2bUm8yO/bl9Lria+6ptaCqagCfFbkg+34jt4XjGC2Kyv17k3e3V1jSGz0urq4K
	 3+CIG4v7qWmXPr+kKVqrPYKPaJQ3moZY2et8ezMW1k0CiAuPpXUuoOeqxt2zOp2rwV5TM
	 yw09n5vudlRNRoiPWzzxomkvzZMVzTlrKW+qtuOeojTp32GWIQV7m0v/6QFO+RVzL5ur9
	 LkaQ/ppwTP6FQya/S26GIMxpc3fS1ROdaW9BAqBgj5PTx9TbQ+ZuLimFsQHbs9vlnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E86F606A31D
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E86F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=h7Td3YI3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4e8cea62795so539547f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=h7Td3YI30QYBwxGseWqAtoegYRGMxU+t8YIJ6VvFIdODE1p2LgUI3sPwxIqt3qdsdi
         u099seN8X4aO4Z1o98+oO61ndVYK8cLEzU2uV9cueXF3hCFRBRxGNEo8SfW2mjZckEk/
         Xe8ckSW5vdM2lysj/SMUQ5voX2ysGLsaM2lUdZuJ5cHSERIQIIjeYB5v7+w8XaNHUNvM
         L/zz0MYAOKtX0ijvQeHZEltj9S6JtXwHS7YhgUrFJwGdTkLjWIMr+40i1hTO4kgFR5El
         7eqgQEtlfuWyN3koS4vpOmcxhedR58TGDmJZGbzp9+pykqy/fymnLaafstlhRk9vLq+8
         Ih3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFdTIU8T6IOwPUe3wUxlwsPb2UYU7UNm7b5E+pAW1Qo=;
        b=b7Db7CjyY30cd4GUmuDrtNQFcGSJbvkvT5kBW1/Vdoc3Ob7kOFIx2hh4L06hpoWRJk
         JSLnysX742dPTt2F+xwQiZoU03e4MvZIHfQSeWbRr/n2utZMcbEFQJJVcIoSNGmas/f4
         hp32fMaf6VRpLYs9uxJARt0FsnaOtGl1JHyq3nYmq2AKRKoTryFd5vLfqCbAtsE4LdRw
         xcTsPACOUTD8K3p8UmZUUHGhZcBuvYzUgU6ZMwdM+Hd+QAAMQKeDswi1yhsBjpaKGB7S
         DflYPHXSvPdGkVjKiWy/+GtVU+xvW0rSodUsPyzY+IcHRJUcVBZkgLYaU0L3KpAJekrd
         2jSQ==
X-Forwarded-Encrypted: i=1; AL+hErGBQ7eJ4rD9xZIeCUKnwnYNlTKdOvBeJEA+m60ubN8hGNCOoAWiWwKvY47MI7jjHjHlCxmgxMF4IbQS@vger.kernel.org
X-Gm-Message-State: AB4q+uF8HUal1ato1vTlwLxG7Z6Cqv5THQCIGmF3R0Wn1Qp/AOI/Frag
	dtwvc0dhe0YrBeyUi9u15lLoGxgXTca9+0GSe11ex91LfGR7cSM9zQyARRXF/w0oxVY=
X-Gm-Gg: AZFdTZeh8CKnsv9eDiNDfYcse960aLe62xiaS0x2RbD41YvbmGa7T3+sUsBLlnaaXaj
	W5LUrqFvl8yNFvhq9me9Kipj2DC1gcY2UOSd9VvlOvV+SejU0zcIwI1xpcufU/MBcMwrkSLigix
	uccufq74mkYz/4aTXsVW21kI47yIq8IW2VOkT5Zln46XTljyNZKCPBYzJuChkVpoygdKEHKtBRy
	OnzOpRBqRtWdcSt0jrZa4YC4XX0ldcn5CD8y75a6PSAdoolRPdlRicVH7A9m9jlN7TaTLRozmQ7
	eRQLYkOy4NaSbG59SgNK+1zPgjeuzU2INeL0cxu/sSngSKLv2iuU8AHmC1F38EpFqw0wUscPtsp
	GPwDp2GdbhJ6+5GXL+fbu8XLDcVlowE+pAN+He7sX9xworT98KWQi/XVM3cZo2yw6mPHLDLuOsX
	SApwqQUYrdmmgkzLVDDUqRKJD0zZfg+XzLR7zjg569xiolehR4s6ufbb/KgEsNaEAZFQlvAX01Q
	EOFCAogAQFIoYpYQhx22LaiX1LUlm8oz6LpUi7kNfEMPOtAjiu55GGA3zkd718HZRFDPe35dwsF
	8kTRTDq91GB8DxRgHUSZAJ6CkBVdL6iKfULFaYScLvUeXTF8xZ3vCoClWYq0+xGEKWPWEh0uH7s
	NmlI4qL2IysPq0b6GZszMQe+iFBQl5SIKqdPtJ+VqBTWta0Vt0RE=
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr8745813f8f.10.1797526815664;
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:15 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 15/43] ceph: don't export caps when the client is fenced
Date: Thu, 17 Dec 2026 17:59:27 +0100
Message-ID: <20261217165956.2732454-16-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..50d22b4f22ae 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4476,6 +4476,17 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static bool ceph_caps_torn_down(struct ceph_mds_client *mdsc)
+{
+	int state = READ_ONCE(mdsc->fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4592,7 +4603,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_caps_torn_down(mdsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_caps_torn_down(mdsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
-- 
2.53.0

