Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526819;
	b=rdw3kvAE3AYwmRy+gKWUkQ6DQKyaR8su7ZUyva4r8HYbXLQJaCK/5b6mZxVwUaDLbBkj
	 u0KG4OKluEgb08QXzOMdnstfZUBr85+esA5jLBZtwTF4R1ktl8zqkETRaqT6rbDOcXeWw
	 8CQtf7FmPJx+iSPAANR4POXsQk5zpEYs1lzXjaVLUHQQ0mIUb/a+UIwUDc+aSo+0vJcGl
	 uQj8st1zMnYSnCQHeffH6RWudwzCWDgaBEHcR43gQy2x2UU9oxm2QLwKGPccHudJw8FON
	 6qLwTnEzF3P7ixMwhJ2YzrlthHCYJaZYSCtfwMVuCCsR6EQnBJarjsjzMCkVEjL3W0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
	b=fWYrbujit9vxcf/VrVizlzgSh55zhQYzmwKjhNRrPCfTOdAgoPOjpDDaCQ+blrMAsoZg
	 wffH8YDChmPx5DKm5BKKyZJ/oDi9xEJBceW+I18RrsjcsXEBCJEupY090zK3OoLi/XNcY
	 t3fqlIWtvrxeGNRlXE5ysIHlh5o8vBN/WaGZ2MJ1uVvSl6HEpvFu8lxQfiqOOYITiB8lr
	 +Vu55vLmLrRVMIXCVb8OkU0bdHcWxHtauOGehWjHM431tArxU914TJcFtIUiWp9v+Lg4V
	 2jVndYcW8ZigRubhYMs9W2cM4fFq3Z1Ve5VTom0tleAGLdMw4WqKqrsHCboCw47J6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="DoW1/ltH";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96240606AFD7
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96240606AFD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DoW1/ltH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so614237f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526818; x=1798131618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=DoW1/ltHFgEwG3RUOJlQ0pHzAu6hTvEg6P9AUD6MAmwotE3LTRjlIdLAqZYv65CQfN
         SMKlapblIqCnSNx2Hp7F2lZsmUeWbfqRy5lOz7gnjZPKi6qd1fdAIaVWKP64qXWx94P/
         KkG0Sv5NUBk9Z7/XdIUJgnIDXog6DgsIhLckpIpGqkW52azSQQL1kh55iVvBYSXNo42k
         O5WlYgISDssAiYSc4zvkyKk6/g79GlqkxobVDMdm7grWZZYVPrqV28qNOOEExyz2j/lV
         O6A1VNmmYO3aMwPzelAQtnkAyCQQD7fJZtd+fLSjzo0+lthEVL9cv8uL2BBFD47UdhI9
         4vcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526818; x=1798131618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=Jkgk4qJtqMyjiiqJzc0tp5FErLwXafegMbOXwivUAQ5CcarTxy41AnWTOSCtmLKxWa
         PIkMpagVzLaQmUGCgn8vIhvwrWntjyupWNc9/vHnnKtX5Aa9jfxmIA+11/QXphNum6AN
         9lYJNztwXAYuJxHNMXbGYMv76hiv5LTYey8Pw6ICNwjqK0KDY5EzpeeAmVvbw2MINROd
         2rAh4EYWDP5WrwYPQatUkV+FWgc26UdJAt5QeQwCRdhf8TvSSGo4S4PlcsuZ3Kj/srhG
         GneHnqsAKEGaHy5DYo4KBWbma3Dh6XLKnrqsX5bqXZyG3GOihBXsgEDenmK+6JUlwh7q
         Ghzg==
X-Forwarded-Encrypted: i=1; AL+hErGW8eZpRGombf9+V9zcNb9WxU+vYykhmkczRlv75xiPXDvfZZm1m6rNKiWnL5kLxh2AospjLW4kzCxV@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Nwyoc0HHvwTo7Iwb9iVQQxjqnuvrGp8Cu/Tfyzf9gR7OfVK2
	pKXT38bxpojsuo9lW5Kbr56yUotaxcOyRckObjcpqwMrWVV5Wm1VVOrfq+sgkBsCpZg=
X-Gm-Gg: AZFdTZf2AQ+YMEGXxS/W0IlpqAyNUsNluCnL1VVXNOH2ue6bBAxsiByRq13e5fnONin
	OFlyhrCUFFRzRarUOrognhG0iYImyzORHR1t6DYsGFqL1Ee8++6z3T8EUXT4Krqc6GoL5NUxSse
	QL5AHM1WCYE7x/F0sy/R3dgSB0GniK/dmM4OIsExHuS+cLvHb4XFhfaLLk3U6jOrfz4hFx7PQfg
	bv+P+bx0hkOE2PhcFf/c7EJKL4BO+TKb3bzJEprBWVSsdrXLR9ajR5OeFt98QioVAaouwncMp3/
	f13VoteFuT9IQARjhrf9avaTWK7CUSZP8NRcOVOA8gchVmBZ9m7KSN0OdeMn++AhH3DW7wH3lqk
	CQv3dTDW34ayFl8yRe7IEWRSlwSwQa/8o77Gf/tuWZuTwdGdQ+xwjX/2szdlK1V3ryHOV4kD3fX
	avWOLKnD/HiZLrhQ7MY32+XtG+51k1uasVHFeqwhWwBMSaaedsHRiJBNfMLZtuionIdyVcYZacW
	NaOHQvQP9w8o6c4Xbayw0y6Lu7Q3ImDeZU8HvF/wm9ixV4TNf+ZDhtN+hmRWBE01rLP3BJom1zW
	cTa/vlH4c4FsFh5dtwm18Tk/kFsdh8xiAqngBK57eRTcTZ2dtJ/SXpkzH/juVj1Tr8FHLKTTjDa
	0OpkZu3fawGQhIxEfudcEnf9K2LhIubPoZmKeeKTYG5J2ccZwszjZ
X-Received: by 2002:a5d:5f49:0:b0:4ec:124c:4800 with SMTP id ffacd0b85a97d-4ec1b21a29dmr5126944f8f.8.1797526817656;
        Thu, 17 Dec 2026 09:00:17 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 17/43] ceph: don't wait for I_NEW inodes when removing session caps
Date: Thu, 17 Dec 2026 17:59:29 +0100
Message-ID: <20261217165956.2732454-18-max.kellermann@ionos.com>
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
index 7bd1af393a0e..ccc7ee162fab 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2099,6 +2099,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2115,7 +2116,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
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

