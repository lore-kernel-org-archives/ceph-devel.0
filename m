Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=W5RHiQbDM6UHfpRCEM64171zpRIc9waPoEaL/Ox5n6H6tTrVOT0eLMNgL0wQ6XYEBDLf
	 O1DGGzP+rYqaFby4ohTl4c5EkenTIbyDnh80v7P8vkIRs6ZxxVngbBnr2hhGqYlSscqEd
	 yOYQmcY6jSAt3TGGIDK5+kUcqHxIFZlxeEzoiItK8FS/asww/0e3k1/7phz18VYte542A
	 hZnmGjSXxjhKmqxBuzZLXEhmMjH0xYySu6MFV/obegCKHeopYmTo44MbENyAq3XfZU7Q/
	 PqiftNMxtaQtYkdsKyMeGpUtcSRcjNDDjExOLhrvilvKXOW3SB3jrUCzjO/ig40uNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
	b=kC4qIZ2okH8KHRKN2j6BkxZ/MfjxRtW+H/kN8ec9TXu2HuJfdSoOR1BegHXZ+VNnw0zc
	 ujh6ptvA9HF1XlBgMXD+7h50jdsxF/FryJj6t1nlcHwoWHPhbVrIHGOLSzT8czWIPoYTZ
	 +gSe6uy8JjtyfpyMQt+hyeQODADcWMV7Wov0dCb9huZ/4o5CQzfgfEpFqRdL8PF5LXTT1
	 iAzNmy/iPwnt2j0cBD7m0UDCUA2BWIfxK4x/nKEERSm3RsW+H+lnP2VetZUGo0Ra8vroV
	 URpDvG86M+Dt851qntb28CvJ6Z2YKmPLmyYHyYIrzpltIrfJXXzRxe4Z/yIQsPiSlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D04E606EB0F
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D04E606EB0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683702f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=PGnnLv1ovc7a7ZznQvJLotks4U8jQN3ovZALUuTH/0FLd8muADbTAEXB01M2C7IDRQ
         s1Qh2DMjI3Q8ct52yDLtMmVzvoZRmgb4jpFjl0SJ67IV/VyTONNMfssOc6i2vq788rSn
         02Nv01gjLkyDygSzlosx1rAnmUEcJ3EmNyMVBOlFHYhm65BPSbimNFY7JSyNBXTIABnR
         uwECFMq5NhCntmj9HelBXAZmggwSNlXbkxnv18tjGnlnWOgUSQSUqTnzbPySEak14cXu
         JoYhfaXVBxF57IVrsP7pNcfB9lnnjmOQq711o5odu5t7acfMwdY7zOTGW214c6BVEbuC
         5+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=m9Je7MblR45ZsjgIFxHP3iQuPR83hVoUYcLMkhqJTvj4607eaCT/RIbiJ0h+tr+6rO
         RxzT5mluWGOK7E9495+E1Odr5gmrZYD0HHb4pbImFHCPJELRkCB9KkT7He1a/E+nvl9S
         hfHY/rJQZGjZc0YQwURtn3wAJDsE2wxSqS+B2HuwSXAF/E0JsQmbJknbv/FN3aXzpdlF
         VbXpue7Hi3bk93XWISmQ7kSech6Q2EPtrC4jmQ+8epGsbgVHC6/fZT15bEfF5wgxmDYZ
         Sjg5bB7/OMbl4Dywxw3/kjQ7Z7/A/toVFgnZMdjwoJCY0/wSQ/itFy03PVfj+3i0nvvp
         e4Dw==
X-Forwarded-Encrypted: i=1; AL+hErFaKX6KUnQOPJ6VDVNGbnHhtdUW+0oFCQXnlRC6h7d5cWOpfg1CXEpFHRWFRHDkbuWs9LAsaEPvdeHQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFV4DvB82doU6qbuetF79NTPjiAwk/BzgXg6hFXktGE2JMTomhL
	ARm2oYYTDE7P8wAoOzaFyB9E7+hPBorAYYTIWcex6M/xG0izn/aOis9kWfF7hD9oEx8=
X-Gm-Gg: AZFdTZcJaOfq+Ow9kmvubBNBL7pIp9oaMiRuacA4BVGQQ6rL5XTWErfPHe/BcMFhoW6
	Td2Z0qalwi6DvfE7TJICwMAJIlxmt87HjtZUkXqtYOP9kFnTpBazABbRa8b9oqD6c7+8MGqPQZI
	OBFmj1bVLx7AP4rutOEbMGqrjbvyRZcGCmy9V/XCa330eN+9qQvLys4KMVqNq0omMPu+9Q4X7PZ
	pw+YhRvfCYoyJYDIGQ4iAehUva6djU6gin7Z1ugjc5h6wZfGEvVK88D+meiG3jkYgr3b1LPUuWD
	sfPt+EUZEo0YMzJyiubbdtY1w3WpWX/2ZvUp01E0+kPKbDZOKQSqodxHr6wh4TPzwW7MhfJPBiQ
	eh2SAN9BmRaObFa9KCFqGgzQ5VUklfm3Rl9uJLbG9JplnuhckqD8UdHiADb204r8kd7BhjvHmyW
	iuoa6X71Q5HG1Wdq6M7ccTui0HX1X8xqzv/vaPyxiuzJEO+OYMXoT5yaVVqNRDFYL903JA/k17l
	KEamPj+iNwlEQsd9cNJ+xa9OpI/9qYMNgi7Mlg46aX/UxB27QsXSLRsk9DAnDAuX1TZIYECywye
	DP3p6yCh5jzDPRhABhsRh4CkpAZ/dlgWf6WcQmLTa3hGerd5+mrk1eLz6P/Cuw/m2CYb/x+xKZV
	i77huk5hv0XpQyXjATxuB/zJh2PA1Nc+f00wTkIJznE4W8xcMjtUTcewdfzi3PPCOUCK6xZE7
X-Received: by 2002:a05:6000:22ca:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4eee3107366mr9997118f8f.36.1797839567846;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 31/64] ceph: queue no cap release if allocating its cap fails
Date: Mon, 21 Dec 2026 08:51:36 +0100
Message-ID: <20261221075220.308494-32-max.kellermann@ionos.com>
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

ceph_handle_caps() dereferences the cap it gets from
ceph_get_cap(mdsc, NULL) to queue a release, but that returns NULL if
the slab allocation fails and the reservation pool is empty.

Skip the release then; the MDS revokes the cap or the session ends.

Fixes: 745a8e3bccbc ("ceph: don't pre-allocate space for cap release messages")
Fixes: ce72d4e0f179 ("ceph: issue a cap release immediately if no cap exists")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that added the unchecked allocation
---
 fs/ceph/caps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 45a7310ad825..da1f56e62e5b 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5080,8 +5080,9 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 	 * along for the mds (who clearly thinks we still have this
 	 * cap).
 	 */
-	if (do_cap_release) {
+	if (do_cap_release)
 		cap = ceph_get_cap(mdsc, NULL);
+	if (do_cap_release && cap) {
 		cap->cap_ino = vino.ino;
 		cap->queue_release = 1;
 		cap->cap_id = le64_to_cpu(h->cap_id);
-- 
2.53.0

