Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702298;
	b=qgGSsBlJDSdnb2aML/TfdTml1ukTfFVoH4KMytekbxhb/dF2VQthDyN9rRu9WeFty3wx
	 JAeRkE2FAuDVtZ41M/GHOa8gaULNYGucw0IkjeU4JG0RPEWEbMUwRkkw1juXG52eBk5cn
	 pMOwHts+JgYCsoAtu8IMybQAVYRdzmgRzYQR/KNtyC6dmGPkLy1qf26YokpcXjadYuUoE
	 q/pezb6Ti6/NWgU5IRLFpUB/4DEuVgTZRNqIn0sCJdyFsos6bGDbbwxzQnZhLtIRgNi/3
	 5dGNWZXVX8GgSA5WfBAYqK8B4VN+hX4bn0nd1MpD9S1pSDICignGqtN8fs6YR5aaSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
	b=u0vFgbI13NTnKZTmbgP+NafvEAbM6WR5uXupIVAiPuSUhxGCV9LN0R+VFO5uRpQayQRP
	 SKfp1+9HvZjQCCCIAYb9LutBzvJljQkJYaxXM4sb6glckLJzpaw+McxAowSfuW4rAaHV2
	 9m9isNoBty1C7kfifLPcTo4N17IvmWrKVZlmCVC1qiOfM+/5iQnk4AMY9v6Hr8lXgepr/
	 lKfb/bVWh7d/ce+wp4zwYi4mZJRognBZhfPJLv7c7jk2HGqgGgQUzudDh5j18sa9ysj6E
	 cYqaNTyBmSaYT0QSRTAk8bTDFLgSpwLKa3VJh3YH+dfKTufjb+G/lVOAPcwQYSFJAqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3FF606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso15412331fa.1
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702296; x=1798307096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=xLUaHEhyjXbNRvRNp7bbsPszHsLwqmXpLCfqHG3gh+/NIHfJQQVF/VDILXZAY3utQa
         /fQHgGOWK5JRXPHET/13fpLYidJZ8fYijTn6QjoVV8D83LgeuBtAIVUYuyY/iPQVfVKA
         jRv3fJbkYpnUjJ45Fqpq0tjdPGQOGmCtmCbVMMYX0guA+YSKZKg2aNZeDN0xOTMh1+I3
         detuKF7IMaDIGEglh34bVSK9yVh5OsJzXvJuKlK6ONAiMmjpUFu6DwCj4vR1veivy5zL
         YvHVmGnArETjLoeBNw/4RESZzErEquDwUB0rWzsK8LmHuo0ImMzMBpkf5CZwku3vhg/P
         ps4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702296; x=1798307096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=SttkqwdkNmjZoHO0xHo/Lb1BWHMO2Zfs7gyrFGM6P7h2/KU7CnGKeahO81wNQ2j+0G
         gPU/7MqHmVjDLtPYzNYy1/HgHqoXvjs/LroHkdUWhIsNbog7m6i0kPgM+jZ2QCrIVxjC
         4s8t8ymgAVGfianllfKrJz5+sq6DksUIAGM5MfNrWyS8suOApHkFyJDIW52xAdj0PM8L
         4tp5T2oJGwV0Hl0RHLCUAGiOWKmhUtaQ+sUqYADXBV+4UQs3Lg8ESyigTxPVR00nFLSM
         twCmqod820yDBtzPlW3fH1F29oDgw7B7XOZEmHqTMJEiBEkRrBzm6QG8AxiFDrYQMSNA
         g9lg==
X-Gm-Message-State: AB4q+uHQEeG2HICxuUZi+uu8ur6XFqqizYEaRbVKrs7f9hV50JXCTGGD
	N3lJoNSWO1GFcSevcKqxyQmkdZaTLKFvkXIUleObny7MmuakowjsAfqS
X-Gm-Gg: AZFdTZcGWO7pKl8nD+RRZCqc395mEvypgKyy1RlxZl87lHJdFjBpALGQG7xZpjH1Ibg
	IIz9UEjomgrzQ8qKBnVrD7A5fZkqifqMA3xndXHWKh9DgB3Z4TzyaXqDuKwUVTOJRco0uHf2gj9
	e9fkJ7OySO540l0DPB7IzZKfnp31bC2SbRPwZLHCmwXQUk7Dcv7wEeWG9DVCm3bcoUe7C1p92nL
	82hv88r+h4ASg9u+v6KBAD73b3Xp8XvnQa1cQos5POUrRwDLPB8urMBMugASDqRQAT9qHrqHUID
	vUY03DYGFVWSrUzi8ILQAAq8KF7sM+0p7qXxj126DU0qP5L76/1Dd9pmNh3wLNptKH+xtAkq5xM
	cz8zd27Z4xiLUwEPM+V9d3b2UgPlWO5vqcKp8vZk7apDmDpcaBMrXp/EfFzPJhQQdDUm//NsZp7
	UtHYgvq0hVc9YQPDr7Dl1QVTh5JLcaK5nBDmmmECW9pB+ZMjNVPGivccFQZhy8qOCcAYt6PhfNO
	Sz8c1uOlFIq7ZymBUe1JaVt8YgUWDvPx7dtkRNw+KZW3Sj8CjNsrnPar7N5390/Lpn4Yqs/DXIO
	hsMszbqWbW2Ki9Xjh4coIOOlIwhuvvCFW70dyTX7tFeUzKU=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2ea:3cf4 with SMTP id 38308e7fff4ca-3be7cbaab94mr5188041fa.8.1797702295870;
        Sat, 19 Dec 2026 09:44:55 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:54 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 2/2] rbd: validate ResponseMessage before decoding its result
Date: Sat, 19 Dec 2026 17:40:32 +0000
Message-Id: <20261219174032.61962-3-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_request_lock() decodes each notify ack response with
ceph_start_decoding() and then reads the 4-byte result with
ceph_decode_32() without consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated ResponseMessage -- say 6 bytes with
struct_len set to 0 -- makes rbd_request_lock() read the result
code from whatever follows the response in the page.  The value is
then returned to rbd_acquire_lock() and used to decide whether to
keep retrying, treat the peer as dead or give up on acquiring the
exclusive lock.

Check struct_len before decoding.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 5c0be4eb9e78..35d780a065f7 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -3815,6 +3815,13 @@ static int rbd_request_lock(struct rbd_device *rbd_dev)
 				goto e_inval;
 			}
 
+			if (len < sizeof(u32)) {
+				rbd_warn(rbd_dev,
+					 "malformed ResponseMessage: v%u len %u",
+					 struct_v, len);
+				goto e_inval;
+			}
+
 			ret = ceph_decode_32(&p);
 		}
 	}
-- 
2.34.1

